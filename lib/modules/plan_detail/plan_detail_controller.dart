import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/subscription_plans/subscription_plans_controller.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:gathera/widgets/subscription_payment_dialog.dart';
import 'package:get/get.dart';

class PlanDetailController extends GetxController {
  late final SubscriptionPlanModel plan;

  /// True while a purchase is in flight (drives the button spinner and blocks
  /// duplicate taps).
  final RxBool isPurchasing = false.obs;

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

  /// The total charged today. For subscriptions this equals the plan price;
  /// shown verbatim from the store so currency/format always match.
  String get totalAmount => plan.price;

  /// A renewal note tuned to the plan's billing period.
  String get renewalNote {
    if (plan.package == null) {
      return AppStrings.renewsMonthlyCancelAnytime;
    }
    final String duration = plan.duration.trim();
    if (duration.isEmpty) {
      // Lifetime / one-time product.
      return AppStrings.oneTimePaymentNote;
    }
    return '${AppStrings.renews} $duration · ${AppStrings.cancelAnytime}';
  }

  void onProceedToPaymentTap() {
    if (isPurchasing.value) {
      return;
    }
    Get.dialog<void>(
      ContinueSecurePaymentDialog(onContinue: _startPurchase),
      barrierDismissible: true,
    );
  }

  Future<void> _startPurchase() async {
    if (Get.isDialogOpen ?? false) {
      Get.back<void>();
    }
    if (isPurchasing.value) {
      return;
    }

    final package = plan.package;
    if (package == null) {
      // No real product attached (should not happen from the plan picker).
      _showFailure(AppStrings.plansUnavailable);
      return;
    }

    isPurchasing.value = true;
    try {
      final bool unlocked = await PurchaseService.to.purchase(package);
      if (unlocked) {
        _showActivated();
      }
      // If !unlocked with no exception, the user cancelled — stay on the page.
    } on PurchaseException catch (e) {
      _showFailure(e.message);
    } finally {
      if (!isClosed) {
        isPurchasing.value = false;
      }
    }
  }

  void _showActivated() {
    Get.dialog<void>(
      SubscriptionActivatedDialog(
        actionLabel: AppStrings.exploreContentLibrary,
        onGoHome: () {
          if (Get.isDialogOpen ?? false) {
            Get.back<void>();
          }
          // Land the new subscriber in the content they just paid for, with
          // Home underneath so Back behaves normally.
          Get.offAllNamed(AppRoutes.home);
          Get.toNamed(AppRoutes.contentList);
        },
      ),
      barrierDismissible: false,
    );
  }

  void _showFailure(String message) {
    Get.dialog<void>(
      SubscriptionFailedDialog(
        message: message,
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

  /// Store-derived intro offer copy for this plan, or null when none applies.
  String? get offerText => plan.offerText;

  /// Opens the in-app Terms & Privacy screen linked from the purchase screen.
  void openLegal() => Get.toNamed(AppRoutes.legalPolicies);

  void skipToHome() {
    Get.offAllNamed(AppRoutes.home);
  }
}
