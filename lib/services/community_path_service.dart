import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_strings.dart';

class CommunityPathService {
  CommunityPathService._();

  static int selectedPathIndex = 0;

  static bool get isMensPath => selectedPathIndex == 1;

  static void selectPath(int index) {
    selectedPathIndex = index;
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
