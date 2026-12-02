import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:get/get.dart';

class CommunityPathService {
  CommunityPathService._();

  static int _selectedPathIndex = 0;
  static bool _known = false;

  /// 0 = women's path (GAL.EX), 1 = men's path (MAN.EX).
  static int get selectedPathIndex => _selectedPathIndex;

  /// False until the user's track has been worked out (splash / login /
  /// onboarding). Until then the app uses its neutral colors.
  static bool get isKnown => _known;

  static bool get isMensPath => _selectedPathIndex == 1;

  static void selectPath(int index) {
    _selectedPathIndex = index;
    _known = true;
    // The dark theme is colored per track (GAL.EX burgundy and pink), so swap
    // it in now that the track is known.
    //
    // Set the stored DARK theme directly. Get.changeTheme(dark) would, while no
    // dark theme is stored yet, replace the LIGHT theme with it, forcing dark
    // mode on even with the Dark Mode switch off.
    final GetMaterialController root = Get.rootController;
    root.darkTheme = AppTheme.dark;
    root.update();
  }

  static String get communityLogo =>
      isMensPath ? AppAssets.manExLogo : AppAssets.galExLogo;

  static String get communityTitle =>
      isMensPath ? AppStrings.mensCommunity : AppStrings.womensCommunity;

  static String get primarySubGroup =>
      isMensPath ? AppStrings.mensCircle : AppStrings.womensCircle;

  static String get primarySubGroupBody =>
      isMensPath ? AppStrings.mensCircleBody : AppStrings.womensCircleBody;

  static String get secondarySubGroup =>
      isMensPath ? AppStrings.mensGroup : AppStrings.womensGroup;

  static String get secondarySubGroupBody =>
      isMensPath ? AppStrings.mensGroupBody : AppStrings.womensGroupBody;
}
