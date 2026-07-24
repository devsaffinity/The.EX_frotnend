import 'package:get/get.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/subscription_plans/subscription_plans_controller.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/widgets/subscription_payment_dialog.dart';

class PlanDetailController extends GetxController {
  late final SubscriptionPlanModel plan;
  bool _isProcessing = false;

  final List<String> benefits = const <String>[
    AppStrings.privateCommunityAccess,
    AppStrings.exclusiveCohortConversations,
    AppStrings.futureEventAnnouncements,
    AppStrings.premiumPostEventContent,
    AppStrings.speakerEngagementOpportunities,
    AppStrings.priorityEventInvitations,
    AppStrings.membersOnlyResources,
  ];

  @override
  void onInit() {
    super.onInit();
    final dynamic argument = Get.arguments;
    if (argument is SubscriptionPlanModel) {
      plan = argument;
    } else {
      plan = const SubscriptionPlanModel(
        title: AppStrings.monthlyPlan,
        price: AppStrings.monthlyPrice,
        duration: AppStrings.perMonth,
      );
    }
  }

  void onProceedToPaymentTap() {
    if (_isProcessing) {
      return;
    }
    Get.dialog<void>(
      ContinueSecurePaymentDialog(onContinue: _startSubscriptionFlow),
      barrierDismissible: true,
    );
  }

  void _startSubscriptionFlow() {
    if (Get.isDialogOpen ?? false) {
      Get.back<void>();
    }
    _isProcessing = true;
    Future<void>.delayed(const Duration(milliseconds: 250), () {
      Get.dialog<void>(
        SubscriptionActivatedDialog(
          onGoHome: () {
            if (Get.isDialogOpen ?? false) {
              Get.back<void>();
            }
            Get.offAllNamed(AppRoutes.home);
            _isProcessing = false;
          },
        ),
        barrierDismissible: true,
      );
    });
  }

  void skipToHome() {
    Get.offAllNamed(AppRoutes.home);
  }

  void onShowFailureTap() {
    Get.dialog<void>(
      SubscriptionFailedDialog(
        onTryAgain: () {
          if (Get.isDialogOpen ?? false) {
            Get.back<void>();
          }
          onProceedToPaymentTap();
        },
      ),
      barrierDismissible: true,
    );
  }
}
