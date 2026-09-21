import 'dart:async';

import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/app_user.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:gathera/data/models/event_doc.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/data/models/update_doc.dart';
import 'package:gathera/modules/event_schedule/event_schedule_binding.dart';
import 'package:gathera/modules/event_schedule/event_schedule_screen.dart';
import 'package:gathera/modules/home/home_model.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_binding.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_screen.dart';
import 'package:gathera/modules/session_detail/session_detail_model.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_binding.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_screen.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final RxInt currentNavIndex = 0.obs;
  final RxBool isNewUser = false.obs;

  // Reactive Firestore-backed state.
  final Rxn<AppUser> user = Rxn<AppUser>();
  final Rxn<EventDoc> event = Rxn<EventDoc>();
  final RxList<SpeakerDoc> featuredSpeakers = <SpeakerDoc>[].obs;
  final RxList<SessionDoc> scheduleSessions = <SessionDoc>[].obs;
  final Rxn<UpdateDoc> latestUpdate = Rxn<UpdateDoc>();

  StreamSubscription<AppUser?>? _userSub;
  StreamSubscription<List<SpeakerDoc>>? _speakersSub;
  StreamSubscription<List<SessionDoc>>? _sessionsSub;
  StreamSubscription<List<EventDoc>>? _eventsSub;
  StreamSubscription<List<UpdateDoc>>? _updatesSub;

  /// Static config (bottom nav) retained from the original mock model.
  final HomeModel homeData = HomeModel(
    userName: AppStrings.welcomeSarah,
    greeting: AppStrings.goodMorning,
    daysLeft: 0,
    quickActions: const <HomeQuickActionModel>[],
    speakers: const <HomeSpeakerModel>[],
    schedule: const <HomeScheduleModel>[],
    bottomNavItems: const <HomeBottomNavModel>[
      HomeBottomNavModel(iconPath: AppAssets.home, label: AppStrings.navHome),
      HomeBottomNavModel(
        iconPath: AppAssets.schedule,
        label: AppStrings.navSchedule,
      ),
      HomeBottomNavModel(
        iconPath: AppAssets.community,
        label: AppStrings.navCommunity,
      ),
      HomeBottomNavModel(
        iconPath: AppAssets.updates,
        label: AppStrings.navUpdates,
      ),
      HomeBottomNavModel(
        iconPath: AppAssets.user,
        label: AppStrings.navProfile,
      ),
    ],
  );

  @override
  void onInit() {
    super.onInit();
    final dynamic args = Get.arguments;
    if (args is Map<String, dynamic> && args['isNewUser'] is bool) {
      isNewUser.value = args['isNewUser'] as bool;
    }
    _userSub = FirestoreService.to.currentUser().listen(user.call);
    _speakersSub = FirestoreService.to.speakers().listen(
      (List<SpeakerDoc> s) => featuredSpeakers.assignAll(s.take(6).toList()),
    );
    _sessionsSub = FirestoreService.to.sessions().listen((List<SessionDoc> s) {
      final List<SessionDoc> sorted = <SessionDoc>[...s]
        ..sort((SessionDoc a, SessionDoc b) {
          final int byDate = a.date.compareTo(b.date);
          return byDate != 0 ? byDate : a.time.compareTo(b.time);
        });
      scheduleSessions.assignAll(sorted.take(4).toList());
    });
    _eventsSub = FirestoreService.to.events().listen(_onEvents);
    _updatesSub = FirestoreService.to.updates().listen((List<UpdateDoc> u) {
      final Iterable<UpdateDoc> published = u.where(
        (UpdateDoc d) => d.isPublished,
      );
      latestUpdate.value = published.isEmpty ? null : published.first;
    });
  }

  Future<void> _onEvents(List<EventDoc> events) async {
    if (events.isEmpty) {
      event.value = null;
      return;
    }
    final String selectedId =
        user.value?.selectedEventId ??
        (await FirestoreService.to.fetchCurrentUser())?.selectedEventId ??
        '';
    if (selectedId.isNotEmpty) {
      event.value = events.firstWhere(
        (EventDoc e) => e.id == selectedId,
        orElse: () => events.first,
      );
    } else {
      event.value = events.first;
    }
  }

  // --- Display getters ----------------------------------------------------

  String get userName {
    final String name = user.value?.name ?? '';
    if (name.trim().isEmpty) {
      return AppStrings.welcomeSarah;
    }
    return 'Welcome ${name.trim().split(RegExp(r"\s+")).first}';
  }

  String get greeting {
    final int hour = DateTime.now().hour;
    if (hour < 12) {
      return AppStrings.goodMorning;
    }
    if (hour < 17) {
      return AppStrings.goodAfternoon;
    }
    return AppStrings.goodEvening;
  }

  int get daysLeft {
    final String start = event.value?.startingDate ?? '';
    final DateTime? date = DateTime.tryParse(start);
    if (date == null) {
      return 0;
    }
    final DateTime now = DateTime.now();
    final int days = DateTime(
      date.year,
      date.month,
      date.day,
    ).difference(DateTime(now.year, now.month, now.day)).inDays;
    return days < 0 ? 0 : days;
  }

  String scheduleTime(SessionDoc s) {
    final List<String> parts = s.time.split(':');
    final int? hour = parts.isNotEmpty ? int.tryParse(parts.first) : null;
    if (hour == null) {
      return s.time;
    }
    final int h12 = hour % 12 == 0 ? 12 : hour % 12;
    final String minute = parts.length > 1 ? parts[1].padLeft(2, '0') : '00';
    return '$h12:$minute';
  }

  String schedulePeriod(SessionDoc s) {
    final List<String> parts = s.time.split(':');
    final int? hour = parts.isNotEmpty ? int.tryParse(parts.first) : null;
    if (hour == null) {
      return '';
    }
    return hour < 12 ? AppStrings.am : AppStrings.pm;
  }

  void onNavTap(int index) {
    currentNavIndex.value = index;
    if (index == 1) {
      Get.toNamed(AppRoutes.eventSchedule);
    } else if (index == 2) {
      Get.toNamed(AppRoutes.community);
    } else if (index == 3) {
      Get.toNamed(AppRoutes.updatesPage);
    } else if (index == 4) {
      Get.toNamed(AppRoutes.profilePage);
    }
  }

  void toggleUserState() {
    isNewUser.value = !isNewUser.value;
  }

  void onNotificationTap() {
    Get.toNamed(AppRoutes.notification);
  }

  void onScheduleTap() {
    Get.to(
      () => const EventScheduleScreen(),
      binding: EventScheduleBinding(),
      arguments: true,
    );
  }

  void onBuyTicketTap() {
    Get.to(
      () => const TicketPurchaseScreen(),
      binding: TicketPurchaseBinding(),
    );
  }

  void onBookHotelTap() {
    Get.to(() => const HotelBookingScreen(), binding: HotelBookingBinding());
  }

  void onContentTap() {
    // Content Library is a paid feature; unlock via the paywall first.
    if (PurchaseService.to.isPremium.value) {
      Get.toNamed(AppRoutes.contentList);
    } else {
      Get.toNamed(AppRoutes.subscriptionPlansPage);
    }
  }

  void onSpeakerTap(SpeakerDoc speaker) {
    Get.toNamed(
      AppRoutes.speakerProfile,
      arguments: <String, dynamic>{
        'id': speaker.id,
        'name': speaker.name,
        'role': speaker.role,
        'imageUrl': speaker.avatar,
      },
    );
  }

  void onScheduleItemTap(SessionDoc session) {
    final SpeakerDoc? sp = _speakerFor(session);
    final String role = sp == null
        ? ''
        : (sp.company.isEmpty ? sp.role : '${sp.role}, ${sp.company}');
    Get.toNamed(
      AppRoutes.sessionDetail,
      arguments: SessionDetailModel(
        title: session.name,
        time: session.time,
        day: session.date,
        location: session.location.isEmpty
            ? session.eventSchedule
            : session.location,
        speakerName: session.speaker.isEmpty
            ? (sp?.name ?? '')
            : session.speaker,
        speakerRole: role,
        speakerImage: sp?.avatar ?? '',
        speakerId: sp?.id ?? session.speakerId,
        sessionId: session.id,
        tag: event.value?.type ?? '',
        description: session.description,
        descriptionTwo: '',
      ),
    );
  }

  SpeakerDoc? _speakerFor(SessionDoc session) {
    for (final SpeakerDoc s in featuredSpeakers) {
      if (session.speakerId.isNotEmpty && s.id == session.speakerId) {
        return s;
      }
      if (session.speaker.isNotEmpty && s.name == session.speaker) {
        return s;
      }
    }
    return null;
  }

  void onLatestUpdateTap() {
    Get.toNamed(AppRoutes.updatesPage);
  }

  void onStayConnectedTap() {
    // Subscription is only reachable via the Content Library gate now: show the
    // paywall for non-subscribers, or the library for subscribers.
    onContentTap();
  }

  void resetToHomeTab() {
    currentNavIndex.value = 0;
  }

  void onViewAllSpeakersTap() {
    Get.toNamed(AppRoutes.speakers);
  }

  @override
  void onClose() {
    _userSub?.cancel();
    _speakersSub?.cancel();
    _sessionsSub?.cancel();
    _eventsSub?.cancel();
    _updatesSub?.cancel();
    super.onClose();
  }
}
