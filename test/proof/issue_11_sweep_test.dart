// Dark-mode sweep (client issue 11): renders REAL screens, through their real
// bindings, in GAL.EX dark mode (or light with PROOF_DARK=false) onto a contact
// sheet. Data is the live documents (PROOF_DATA) via a stand-in database
// service; the attendee is a synthetic test user.
//
// PROOF_SCREENS="home,profile,..."  PROOF_NAME=<sheet name>
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/content_doc.dart';
import 'package:gathera/data/models/hotel_doc.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/data/models/ticket_doc.dart';
import 'package:gathera/modules/access_code/access_code_binding.dart';
import 'package:gathera/modules/access_code/access_code_controller.dart';
import 'package:gathera/modules/access_code/access_code_screen.dart';
import 'package:gathera/modules/community_chat/community_chat_binding.dart';
import 'package:gathera/modules/community_chat/community_chat_screen.dart';
import 'package:gathera/modules/content_detail/content_detail_binding.dart';
import 'package:gathera/modules/content_detail/content_detail_screen.dart';
import 'package:gathera/modules/content_list/content_list_binding.dart';
import 'package:gathera/modules/content_list/content_list_screen.dart';
import 'package:gathera/modules/edit_profile/edit_profile_binding.dart';
import 'package:gathera/modules/edit_profile/edit_profile_screen.dart';
import 'package:gathera/modules/group_detail/group_detail_binding.dart';
import 'package:gathera/modules/group_detail/group_detail_screen.dart';
import 'package:gathera/modules/help_support/help_support_binding.dart';
import 'package:gathera/modules/help_support/help_support_screen.dart';
import 'package:gathera/modules/home/home_binding.dart';
import 'package:gathera/modules/home/home_screen.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_binding.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_screen.dart';
import 'package:gathera/modules/hotel_detail/hotel_detail_binding.dart';
import 'package:gathera/modules/hotel_detail/hotel_detail_screen.dart';
import 'package:gathera/modules/legal_policies/legal_policies_binding.dart';
import 'package:gathera/modules/legal_policies/legal_policies_screen.dart';
import 'package:gathera/modules/login/login_binding.dart';
import 'package:gathera/modules/login/login_screen.dart';
import 'package:gathera/modules/membership/membership_binding.dart';
import 'package:gathera/modules/membership/membership_screen.dart';
import 'package:gathera/modules/paywall/paywall_binding.dart';
import 'package:gathera/modules/paywall/paywall_screen.dart';
import 'package:gathera/modules/plan_detail/plan_detail_binding.dart';
import 'package:gathera/modules/plan_detail/plan_detail_screen.dart';
import 'package:gathera/modules/subscription/subscription_binding.dart';
import 'package:gathera/modules/subscription/subscription_screen.dart';
import 'package:gathera/modules/subscription_plans/subscription_plans_binding.dart';
import 'package:gathera/modules/subscription_plans/subscription_plans_screen.dart';
import 'package:gathera/modules/my_tickets/my_tickets_binding.dart';
import 'package:gathera/modules/my_tickets/my_tickets_screen.dart';
import 'package:gathera/modules/notification/notification_binding.dart';
import 'package:gathera/modules/notification/notification_screen.dart';
import 'package:gathera/modules/notification_settings/notification_settings_binding.dart';
import 'package:gathera/modules/notification_settings/notification_settings_screen.dart';
import 'package:gathera/modules/profile/profile_binding.dart';
import 'package:gathera/modules/profile/profile_screen.dart';
import 'package:gathera/modules/saved_content/saved_content_binding.dart';
import 'package:gathera/modules/saved_content/saved_content_screen.dart';
import 'package:gathera/modules/saved_hotels/saved_hotels_binding.dart';
import 'package:gathera/modules/saved_hotels/saved_hotels_screen.dart';
import 'package:gathera/modules/session_detail/session_detail_binding.dart';
import 'package:gathera/modules/session_detail/session_detail_model.dart';
import 'package:gathera/modules/session_detail/session_detail_screen.dart';
import 'package:gathera/modules/speaker_profile/speaker_profile_binding.dart';
import 'package:gathera/modules/speaker_profile/speaker_profile_screen.dart';
import 'package:gathera/modules/speakers/speakers_binding.dart';
import 'package:gathera/modules/speakers/speakers_screen.dart';
import 'package:gathera/modules/ticket_detail/ticket_detail_binding.dart';
import 'package:gathera/modules/ticket_detail/ticket_detail_screen.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_binding.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_screen.dart';
import 'package:gathera/modules/updates/updates_binding.dart';
import 'package:gathera/modules/updates/updates_screen.dart';
import 'package:gathera/modules/welcome/welcome_binding.dart';
import 'package:gathera/modules/welcome/welcome_screen.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:purchases_flutter/purchases_flutter.dart' show Package;
import 'package:gathera/services/theme_service.dart';
import 'package:get/get.dart';

import 'support/fake_firestore.dart';

const String _dataDir = String.fromEnvironment('PROOF_DATA');
const String _outDir = String.fromEnvironment('PROOF_OUT');
const String _icons = String.fromEnvironment('PROOF_ICONS');
const String _name = String.fromEnvironment('PROOF_NAME');
const String _screens = String.fromEnvironment('PROOF_SCREENS');
const bool _dark = bool.fromEnvironment('PROOF_DARK', defaultValue: true);

class _FakeTheme with FakeLifecycle implements ThemeService {
  @override
  final RxBool isDark = _dark.obs;
  @override
  void setDark(bool value) => isDark.value = value;
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _FakePurchase with FakeLifecycle implements PurchaseService {
  @override
  final RxBool isPremium = true.obs;
  @override
  final RxBool isReady = true.obs;
  @override
  Future<List<Package>> fetchPackages() async => <Package>[];
  @override
  Future<SubscriptionStatus?> subscriptionStatus() async => null;
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

typedef _Build = Widget Function();

class _Screen {
  _Screen(this.setup, this.build, {this.args});
  final void Function() setup;
  final _Build build;
  final dynamic args;
}

void main() {
  testWidgets('issue 11 sweep: $_name', (WidgetTester tester) async {
    final FontLoader loader = FontLoader('Outfit');
    for (final String f in <String>[
      'OutfitRegular',
      'OutfitMedium',
      'OutfitSemiBold',
      'OutfitBold',
    ]) {
      loader.addFont(
        Future<ByteData>.value(
          ByteData.view(File('assets/fonts/$f.ttf').readAsBytesSync().buffer),
        ),
      );
    }
    await loader.load();
    await (FontLoader('MaterialIcons')..addFont(
          Future<ByteData>.value(
            ByteData.view(File(_icons).readAsBytesSync().buffer),
          ),
        ))
        .load();

    final FakeFirestoreService fs = FakeFirestoreService(_dataDir);
    final SpeakerDoc speaker = fs.speakerDocs.first;
    final SessionDoc session = fs.sessionDocs.firstWhere(
      (SessionDoc s) => s.name == 'No Shame Carrying Kelli',
    );
    final HotelDoc? hotel = fs.hotelDocs.isEmpty ? null : fs.hotelDocs.first;
    final TicketDoc? ticket = fs.ticketDocs.isEmpty
        ? null
        : fs.ticketDocs.first;
    final ContentDoc content = fs.contentDocs.firstWhere(
      (ContentDoc c) => c.id == 'JuuqYlPEcrItXV6aKG44',
    );

    final Map<String, _Screen> registry = <String, _Screen>{
      'home': _Screen(
        () => HomeBinding().dependencies(),
        () => const HomeScreen(),
      ),
      'profile': _Screen(
        () => ProfileBinding().dependencies(),
        () => const ProfileScreen(),
      ),
      'speakers': _Screen(
        () => SpeakersBinding().dependencies(),
        () => const SpeakersScreen(),
      ),
      'speaker_profile': _Screen(
        () => SpeakerProfileBinding().dependencies(),
        () => const SpeakerProfileScreen(),
        args: <String, dynamic>{
          'id': speaker.id,
          'name': speaker.name,
          'role': speaker.role,
          'imageUrl': speaker.avatar,
        },
      ),
      'session_detail': _Screen(
        () => SessionDetailBinding().dependencies(),
        () => const SessionDetailScreen(),
        args: SessionDetailModel(
          title: session.name,
          time: session.displayTime,
          day: session.date,
          location: session.location,
          speakerName: session.speaker,
          speakerRole: 'Speaker',
          speakerImage: '',
          speakerId: session.speakerId,
          sessionId: session.id,
          tag: 'Featured Event',
          description: 'A session from the THE.EX Experience 2026 schedule.',
          descriptionTwo: '',
        ),
      ),
      'updates': _Screen(
        () => UpdatesBinding().dependencies(),
        () => const UpdatesScreen(),
      ),
      'hotel_booking': _Screen(
        () => HotelBookingBinding().dependencies(),
        () => const HotelBookingScreen(),
      ),
      if (hotel != null)
        'hotel_detail': _Screen(
          () => HotelDetailBinding().dependencies(),
          () => const HotelDetailScreen(),
          args: hotel,
        ),
      'saved_hotels': _Screen(
        () => SavedHotelsBinding().dependencies(),
        () => const SavedHotelsScreen(),
      ),
      'ticket_purchase': _Screen(
        () => TicketPurchaseBinding().dependencies(),
        () => const TicketPurchaseScreen(),
      ),
      'my_tickets': _Screen(
        () => MyTicketsBinding().dependencies(),
        () => const MyTicketsScreen(),
      ),
      if (ticket != null)
        'ticket_detail': _Screen(
          () => TicketDetailBinding().dependencies(),
          () => const TicketDetailScreen(),
          args: ticket,
        ),
      'content_list': _Screen(
        () => ContentListBinding().dependencies(),
        () => const ContentListScreen(),
      ),
      'content_detail': _Screen(
        () => ContentDetailBinding().dependencies(),
        () => const ContentDetailScreen(),
        args: content,
      ),
      'saved_content': _Screen(
        () => SavedContentBinding().dependencies(),
        () => const SavedContentScreen(),
      ),
      'notification': _Screen(
        () => NotificationBinding().dependencies(),
        () => const NotificationScreen(),
      ),
      'notification_settings': _Screen(
        () => NotificationSettingsBinding().dependencies(),
        () => const NotificationSettingsScreen(),
      ),
      'help_support': _Screen(
        () => HelpSupportBinding().dependencies(),
        () => const HelpSupportScreen(),
      ),
      'legal_policies': _Screen(
        () => LegalPoliciesBinding().dependencies(),
        () => const LegalPoliciesScreen(),
      ),
      'edit_profile': _Screen(
        () => EditProfileBinding().dependencies(),
        () => const EditProfileScreen(),
      ),
      'group_detail': _Screen(
        () => GroupDetailBinding().dependencies(),
        () => const GroupDetailScreen(),
        args: '#general',
      ),
      'community_chat': _Screen(
        () => CommunityChatBinding().dependencies(),
        () => const CommunityChatScreen(),
        args: '#general',
      ),
      'membership': _Screen(
        () => MembershipBinding().dependencies(),
        () => const MembershipScreen(),
      ),
      'paywall': _Screen(
        () => PaywallBinding().dependencies(),
        () => const PaywallScreen(),
      ),
      'plan_detail': _Screen(
        () => PlanDetailBinding().dependencies(),
        () => const PlanDetailScreen(),
      ),
      'subscription': _Screen(
        () => SubscriptionBinding().dependencies(),
        () => const SubscriptionScreen(),
      ),
      'subscription_plans': _Screen(
        () => SubscriptionPlansBinding().dependencies(),
        () => const SubscriptionPlansScreen(),
      ),
      'login': _Screen(
        () => LoginBinding().dependencies(),
        () => const LoginScreen(),
      ),
      'welcome': _Screen(
        () => WelcomeBinding().dependencies(),
        () => const WelcomeScreen(),
      ),
      'access_code_1': _Screen(
        () => AccessCodeBinding().dependencies(),
        () => const AccessCodeScreen(),
      ),
      'access_code_2': _Screen(
        () => AccessCodeBinding().dependencies(),
        () => const AccessCodeScreen(),
      ),
    };

    CommunityPathService.selectPath(0); // GAL.EX attendee
    final List<String> names = _screens
        .split(',')
        .where((String s) => s.isNotEmpty)
        .toList();
    final List<MapEntry<String, ui.Image?>> tiles =
        <MapEntry<String, ui.Image?>>[];
    final List<String> errors = <String>[];

    tester.view.physicalSize = const Size(1170, 2532); // 390 x 844 @3x
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    for (final String name in names) {
      final _Screen? s = registry[name];
      if (s == null) {
        errors.add('$name: not in registry');
        tiles.add(MapEntry<String, ui.Image?>(name, null));
        continue;
      }
      Get.reset();
      Get.put<FirestoreService>(fs);
      Get.put<ThemeService>(_FakeTheme());
      Get.put<PurchaseService>(_FakePurchase());
      Get.routing.args = s.args;
      final GlobalKey boundary = GlobalKey();
      try {
        s.setup();
        await tester.pumpWidget(
          MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: _dark ? AppTheme.dark : AppTheme.light,
            home: RepaintBoundary(key: boundary, child: s.build()),
          ),
        );
        if (name.startsWith('access_code')) {
          final AccessCodeController c = Get.find<AccessCodeController>();
          c.pageController.jumpToPage(name.endsWith('1') ? 0 : 1);
        }
        for (int i = 0; i < 5; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 250)),
          );
          await tester.pump();
        }
        final Object? ex = tester.takeException();
        if (ex != null) errors.add('$name: ${ex.toString().split('\n').first}');
        ui.Image? img;
        await tester.runAsync(() async {
          final RenderRepaintBoundary rb =
              boundary.currentContext!.findRenderObject()!
                  as RenderRepaintBoundary;
          img = await rb.toImage(pixelRatio: 1);
        });
        tiles.add(MapEntry<String, ui.Image?>(name, img));
      } catch (e) {
        errors.add('$name: ${e.toString().split('\n').first}');
        tiles.add(MapEntry<String, ui.Image?>(name, null));
        tester.takeException();
      }
      await tester.pumpWidget(const SizedBox());
    }

    // Contact sheet: 3 columns.
    const int cols = 3;
    const double w = 390, h = 844, pad = 10, label = 24;
    final int rows = (tiles.length / cols).ceil();
    await tester.runAsync(() async {
      final ui.PictureRecorder rec = ui.PictureRecorder();
      final Canvas canvas = Canvas(rec);
      final double sw = cols * (w + pad) + pad,
          sh = rows * (h + label + pad) + pad;
      canvas.drawRect(
        Rect.fromLTWH(0, 0, sw, sh),
        Paint()..color = const Color(0xFF777777),
      );
      for (int i = 0; i < tiles.length; i++) {
        final double x = pad + (i % cols) * (w + pad),
            y = pad + (i ~/ cols) * (h + label + pad);
        final TextPainter tp = TextPainter(
          text: TextSpan(
            text: tiles[i].key,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(canvas, Offset(x, y + 2));
        final ui.Image? img = tiles[i].value;
        if (img != null) {
          canvas.drawImage(img, Offset(x, y + label), Paint());
        } else {
          canvas.drawRect(
            Rect.fromLTWH(x, y + label, w, h),
            Paint()..color = const Color(0xFF330000),
          );
        }
      }
      final ui.Image sheet = await rec.endRecording().toImage(
        sw.round(),
        sh.round(),
      );
      final ByteData? bytes = await sheet.toByteData(
        format: ui.ImageByteFormat.png,
      );
      Directory(_outDir).createSync(recursive: true);
      File('$_outDir/$_name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
      File('$_outDir/$_name.errors.txt').writeAsStringSync(errors.join('\n'));
    });
  });
}
