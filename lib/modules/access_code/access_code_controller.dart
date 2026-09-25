import 'package:flutter/widgets.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/app_user.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:get/get.dart';

/// First-login onboarding. A 3-step branded intro:
///   1. Welcome to THE.EX (what the platform is)
///   2. Welcome to MAN.EX / GAL.EX (the user's community, derived from the
///      event they applied to)
///   3. Welcome aboard (feature preview), themed per community
/// Gender/community is derived from the applicant record, not chosen here.
class AccessCodeController extends GetxController {
  final Rxn<AppUser> user = Rxn<AppUser>();
  final RxBool isSaving = false.obs;
  final RxInt page = 0.obs;
  final PageController pageController = PageController();

  static const int lastPage = 2;

  /// Gender resolved from the account / applicant record ("Male" / "Female" /
  /// "" when unknown). Saved to the users doc on finish.
  String _resolvedGender = '';

  @override
  void onInit() {
    super.onInit();
    _init();
  }

  Future<void> _init() async {
    final AppUser? u = await FirestoreService.to.fetchCurrentUser();
    user.value = u;

    String gender = u?.gender.trim() ?? '';
    if (gender.isEmpty && u != null && u.applicantId.isNotEmpty) {
      final Map<String, dynamic>? applicant = await FirestoreService.to
          .fetchApplicant(u.applicantId);
      if (applicant != null) {
        gender = _genderFromApplicant(applicant);
      }
    }
    _resolvedGender = gender;
    CommunityPathService.selectPath(_pathIndexForGender(gender));
    // Rebuild brand-dependent pages now that the community is known.
    update();
  }

  String _genderFromApplicant(Map<String, dynamic> applicant) {
    final Object? explicit = applicant['gender'] ?? applicant['Gender'];
    final String g = (explicit ?? '').toString().trim();
    if (g.isNotEmpty) {
      return g;
    }
    final String event = (applicant['event'] ?? applicant['Event'] ?? '')
        .toString()
        .toUpperCase();
    if (event.contains('MAN')) {
      return 'Male';
    }
    if (event.contains('GAL')) {
      return 'Female';
    }
    return '';
  }

  int _pathIndexForGender(String gender) {
    final String g = gender.trim().toLowerCase();
    if (g.startsWith('f') ||
        g.contains('female') ||
        g.contains('woman') ||
        g.contains('women') ||
        g.contains('gal') ||
        g.contains('girl') ||
        g.contains('lady')) {
      return 0;
    }
    if (g.startsWith('m') ||
        g.contains('male') ||
        g.contains('man') ||
        g.contains('men') ||
        g.contains('guy') ||
        g.contains('boy')) {
      return 1;
    }
    return 0;
  }

  String get firstName {
    final String name = user.value?.name.trim() ?? '';
    if (name.isEmpty) {
      return '';
    }
    return name.split(RegExp(r'\s+')).first;
  }

  /// Advances to the next intro page.
  void next() {
    if (page.value >= lastPage) {
      finish();
      return;
    }
    page.value += 1;
    pageController.animateToPage(
      page.value,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOut,
    );
  }

  void onPageChanged(int index) => page.value = index;

  /// Persists the derived community path (so onboarding shows only once) and
  /// mirrors the resolved gender onto the users doc, then enters the app.
  Future<void> finish() async {
    if (isSaving.value) {
      return;
    }
    isSaving.value = true;
    final int index = CommunityPathService.selectedPathIndex;
    try {
      await FirestoreService.to.updateCurrentUser(<String, dynamic>{
        'communityPathIndex': index,
        if (_resolvedGender.isNotEmpty) 'gender': _resolvedGender,
      });
    } catch (_) {
      // Proceed even if the write fails; the in-memory path is already set.
    } finally {
      if (!isClosed) {
        isSaving.value = false;
      }
    }
    Get.offAllNamed(AppRoutes.home);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
