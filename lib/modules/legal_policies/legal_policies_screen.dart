import 'package:flutter/material.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/legal_policies/legal_policies_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class LegalPoliciesScreen extends GetView<LegalPoliciesController> {
  const LegalPoliciesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.055, vertical: 0.018),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const AppBackButton(),
                  SizedBox(width: context.wp(0.04)),
                  AppTextWidget(
                    AppStrings.privacyPolicy,
                    fontSize: context.sp(0.052),
                    fontWeight: FontWeight.w600,
                    color: context.palette.textPrimary,
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.03)),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      AppTextWidget(
                        AppStrings.legalTerms,
                        fontSize: context.sp(0.043),
                        fontWeight: FontWeight.w600,
                        color: context.palette.textPrimary,
                      ),
                      SizedBox(height: context.hp(0.012)),
                      const _LegalParagraph(text: AppStrings.legalTermsBodyOne),
                      SizedBox(height: context.hp(0.038)),
                      const _LegalParagraph(text: AppStrings.legalTermsBodyTwo),
                      SizedBox(height: context.hp(0.038)),
                      AppTextWidget(
                        AppStrings.changesToServiceTerms,
                        fontSize: context.sp(0.039),
                        fontWeight: FontWeight.w600,
                        color: context.palette.textPrimary,
                      ),
                      SizedBox(height: context.hp(0.014)),
                      const _LegalParagraph(
                        text: AppStrings.legalTermsBodyThree,
                      ),
                      SizedBox(height: context.hp(0.038)),
                      const _LegalParagraph(
                        text: AppStrings.legalTermsBodyFour,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LegalParagraph extends StatelessWidget {
  final String text;

  const _LegalParagraph({required this.text});

  @override
  Widget build(BuildContext context) {
    return AppTextWidget(
      text,
      fontSize: context.sp(0.039),
      fontWeight: FontWeight.w400,
      color: context.palette.textSecondary,
      height: 1.42,
    );
  }
}
