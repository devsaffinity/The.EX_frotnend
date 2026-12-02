import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/data/firestore_parsers.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/update_doc.dart';
import 'package:gathera/modules/update_detail/update_detail_binding.dart';
import 'package:gathera/modules/update_detail/update_detail_screen.dart';
import 'package:gathera/modules/updates/updates_model.dart';
import 'package:gathera/routes/app_nav.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:get/get.dart';

class UpdatesController extends GetxController {
  final RxInt currentNavIndex = 3.obs;
  final RxInt selectedTabIndex = 0.obs;
  final RxBool isLoading = true.obs;

  final List<String> tabs = const <String>[
    AppStrings.all,
    AppStrings.logistics,
    AppStrings.announcementsTab,
    AppStrings.navSchedule,
  ];

  final RxList<UpdatesItemModel> _items = <UpdatesItemModel>[].obs;
  StreamSubscription<List<UpdateDoc>>? _sub;

  @override
  void onInit() {
    super.onInit();
    _sub = FirestoreService.to.updates().listen((List<UpdateDoc> docs) {
      _items.assignAll(
        docs.where((UpdateDoc d) => d.isPublished).map(_toItem).toList(),
      );
      isLoading.value = false;
    }, onError: (Object _) => isLoading.value = false);
  }

  /// Updates filtered by the selected category tab.
  List<UpdatesItemModel> get _filtered {
    final int tab = selectedTabIndex.value;
    if (tab == 0) {
      return _items;
    }
    final String wanted = tabs[tab].toLowerCase();
    return _items
        .where(
          (UpdatesItemModel item) => item.tag.toLowerCase().startsWith(
            wanted.substring(0, wanted.length.clamp(0, 6)),
          ),
        )
        .toList();
  }

  List<UpdatesItemModel> get todayUpdates =>
      _filtered.where((UpdatesItemModel item) => item.isToday).toList();

  List<UpdatesItemModel> get yesterdayUpdates =>
      _filtered.where((UpdatesItemModel item) => !item.isToday).toList();

  bool get hasUpdates => _items.isNotEmpty;

  void selectTab(int index) {
    selectedTabIndex.value = index;
  }

  void onNavTap(int index) {
    currentNavIndex.value = index;
    if (index == 0) {
      AppNav.backToHome();
    } else if (index == 1) {
      Get.offNamed(AppRoutes.eventSchedule);
    } else if (index == 2) {
      Get.offNamed(AppRoutes.community);
    } else if (index == 4) {
      Get.offNamed(AppRoutes.profilePage);
    }
  }

  void openUpdateDetail(UpdatesItemModel item) {
    Get.to(
      () => const UpdateDetailScreen(),
      binding: UpdateDetailBinding(),
      arguments: item,
    );
  }

  // --- Mapping helpers ----------------------------------------------------

  UpdatesItemModel _toItem(UpdateDoc d) {
    final _CategoryStyle style = _styleFor(d.category);
    return UpdatesItemModel(
      tag: d.category,
      title: d.title,
      body: d.summary.isNotEmpty ? d.summary : d.message,
      time: _relativeTime(d.effectiveDate),
      author: d.authorName,
      initials: d.authorInitials.isEmpty ? 'EX' : d.authorInitials,
      cardColor: style.cardColor,
      tagColor: style.accent,
      tagTextColor: AppColors.white,
      avatarColor: style.accent,
      avatarTextColor: AppColors.white,
      iconPath: style.iconPath,
      isToday: _isToday(d.effectiveDate),
      detailIntro: d.message.isNotEmpty ? d.message : d.summary,
      detailOutro: null,
      detailDate: d.details.date.isEmpty ? null : d.details.date,
      detailTime: d.details.time.isEmpty ? null : Parse.time12(d.details.time),
      detailVenue: d.details.venue.isEmpty ? null : d.details.venue,
      detailParking: d.details.parking.isEmpty ? null : d.details.parking,
      authorRole: d.authorRole.isEmpty ? null : d.authorRole,
    );
  }

  _CategoryStyle _styleFor(String category) {
    switch (category.toLowerCase()) {
      case 'logistics':
        return const _CategoryStyle(
          AppColors.softCoralBackground,
          AppColors.softCoral,
          AppAssets.whiteBox,
        );
      case 'announcement':
      case 'announcements':
        return const _CategoryStyle(
          AppColors.softSkyBackground,
          AppColors.skyBlue,
          AppAssets.whiteAnnouncement,
        );
      case 'schedule':
        return const _CategoryStyle(
          AppColors.softGreenBackground,
          AppColors.successGreen,
          AppAssets.whiteSchedule,
        );
      default:
        return const _CategoryStyle(
          AppColors.whiteSoft,
          AppColors.softText,
          AppAssets.whiteAnnouncement,
        );
    }
  }

  String _relativeTime(DateTime? dt) {
    if (dt == null) {
      return '';
    }
    final Duration diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) {
      return 'Just now';
    }
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes} min ago';
    }
    if (diff.inHours < 24) {
      return '${diff.inHours} hr ago';
    }
    if (diff.inDays == 1) {
      return AppStrings.yesterday;
    }
    if (diff.inDays < 7) {
      return '${diff.inDays} days ago';
    }
    return '${dt.day}/${dt.month}/${dt.year}';
  }

  bool _isToday(DateTime? dt) {
    if (dt == null) {
      return false;
    }
    final DateTime now = DateTime.now();
    return dt.year == now.year && dt.month == now.month && dt.day == now.day;
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }
}

class _CategoryStyle {
  final Color cardColor;
  final Color accent;
  final String iconPath;

  const _CategoryStyle(this.cardColor, this.accent, this.iconPath);
}
