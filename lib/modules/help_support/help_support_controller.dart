import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/help_support/help_support_model.dart';
import 'package:get/get.dart';

class HelpSupportController extends GetxController {
  final List<HelpSupportItemModel> quickHelpItems =
      const <HelpSupportItemModel>[
        HelpSupportItemModel(
          title: AppStrings.accessCodeHelp,
          subtitle: AppStrings.enteringValidating,
          iconPath: AppAssets.solarLockLinear,
        ),
        HelpSupportItemModel(
          title: AppStrings.ticketSupport,
          subtitle: AppStrings.purchaseConfirmation,
          iconPath: AppAssets.profileTicketIcon,
        ),
        HelpSupportItemModel(
          title: AppStrings.hotelBookingHelp,
          subtitle: AppStrings.reservationLinks,
          iconPath: AppAssets.hugeiconsHotel,
        ),
        HelpSupportItemModel(
          title: AppStrings.subscriptionSupport,
          subtitle: AppStrings.paymentRenewal,
          iconPath: AppAssets.outlinePlan,
        ),
      ];

  final List<HelpSupportItemModel> contactItems = const <HelpSupportItemModel>[
    HelpSupportItemModel(
      title: AppStrings.emailSupport,
      subtitle: AppStrings.supportEmail,
      iconPath: AppAssets.mageEmail,
      // Opens the mail app addressed to THE.EX.
      link: 'mailto:${AppStrings.supportEmail}',
    ),
    HelpSupportItemModel(
      title: AppStrings.faq,
      subtitle: AppStrings.browseCommonQuestions,
      iconPath: AppAssets.qlementineFaq,
    ),
  ];
}
