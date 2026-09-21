import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/app_user.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:get/get.dart';

/// First-login welcome screen. The user's group is already implied by the event
/// they applied to on the website (stored on their `applicant` document as
/// MAN.EX / GAL.EX), so we no longer ask them to pick a path — we derive it,
/// mirror the gender onto their `users` doc, and just preview what's inside.
class AccessCodeController extends GetxController {
  final Rxn<AppUser> user = Rxn<AppUser>();
  final RxBool isSaving = false.obs;

  /// Gender resolved from the account / applicant record ("Male" / "Female" /
  /// "" when unknown). Saved to the users doc on continue.
  String _resolvedGender = '';

  @override
  void onInit() {
    super.onInit();
    _init();
  }

  Future<void> _init() async {
    final AppUser? u = await FirestoreService.to.fetchCurrentUser();
    user.value = u;

    // Prefer a gender already on the users doc; otherwise fall back to the
    // applicant record (which stores the applied event: MAN.EX / GAL.EX).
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
  }

  /// Resolves a gender from an applicant document: an explicit gender field if
  /// present, otherwise inferred from the applied event (MAN.EX / GAL.EX).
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

  /// Maps a gender to a community path index
  /// (0 = GAL.EX / women, 1 = MAN.EX / men). Defaults to 0 when unknown.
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

  /// First name for the greeting, empty when unknown.
  String get firstName {
    final String name = user.value?.name.trim() ?? '';
    if (name.isEmpty) {
      return '';
    }
    return name.split(RegExp(r'\s+')).first;
  }

  Future<void> onGetStartedTap() async {
    if (isSaving.value) {
      return;
    }
    isSaving.value = true;
    final int index = CommunityPathService.selectedPathIndex;
    try {
      // Persist the path (so this screen shows only once) and mirror the
      // resolved gender onto the users doc for future use.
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
    // No subscription step during onboarding — go straight to Home. The paywall
    // is only reachable later via the Content Library card.
    Get.offAllNamed(AppRoutes.home);
  }
}
