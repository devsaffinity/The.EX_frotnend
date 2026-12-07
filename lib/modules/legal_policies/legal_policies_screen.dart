import 'package:flutter/material.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/legal_policies/legal_policies_controller.dart';
import 'package:gathera/modules/legal_policies/privacy_policy_content.dart';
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
              SizedBox(height: context.hp(0.026)),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.only(bottom: context.hp(0.03)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      AppTextWidget(
                        PrivacyPolicyContent.brandLine,
                        fontSize: context.sp(0.03),
                        fontWeight: FontWeight.w600,
                        color: context.palette.textSecondary,
                        letterSpacing: 1.2,
                      ),
                      SizedBox(height: context.hp(0.008)),
                      AppTextWidget(
                        PrivacyPolicyContent.title,
                        fontSize: context.sp(0.07),
                        fontWeight: FontWeight.w700,
                        color: context.palette.textPrimary,
                      ),
                      SizedBox(height: context.hp(0.008)),
                      AppTextWidget(
                        PrivacyPolicyContent.dates,
                        fontSize: context.sp(0.031),
                        color: context.palette.textSecondary,
                      ),
                      SizedBox(height: context.hp(0.02)),
                      for (final PolicyBlock block in PrivacyPolicyContent.blocks)
                        _BlockView(block: block),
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

class _BlockView extends StatelessWidget {
  final PolicyBlock block;

  const _BlockView({required this.block});

  @override
  Widget build(BuildContext context) {
    final PolicyBlock b = block;
    switch (b) {
      case PolicyHeading():
        return Padding(
          padding: EdgeInsets.only(top: context.hp(0.016), bottom: 8),
          child: AppTextWidget(
            b.text,
            fontSize: context.sp(0.043),
            fontWeight: FontWeight.w600,
            color: context.palette.textPrimary,
          ),
        );
      case PolicyParagraph():
        return Padding(
          padding: EdgeInsets.only(bottom: context.hp(0.014)),
          child: _body(context, b.text),
        );
      case PolicyBullets():
        return Padding(
          padding: EdgeInsets.only(bottom: context.hp(0.014)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              for (final String item in b.items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Padding(
                        padding: EdgeInsets.only(
                          left: 4,
                          right: 10,
                          top: context.sp(0.039) * 0.55,
                        ),
                        child: Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: context.palette.textSecondary,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Expanded(child: _body(context, item)),
                    ],
                  ),
                ),
            ],
          ),
        );
      case PolicyTable():
        return Padding(
          padding: EdgeInsets.only(bottom: context.hp(0.014)),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: context.palette.border),
              borderRadius: BorderRadius.circular(10),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: <Widget>[
                _tableRow(context, b.headers, header: true),
                for (final List<String> row in b.rows)
                  _tableRow(context, row),
              ],
            ),
          ),
        );
    }
  }

  Widget _body(BuildContext context, String text) {
    return AppTextWidget(
      text,
      fontSize: context.sp(0.036),
      fontWeight: FontWeight.w400,
      color: context.palette.textSecondary,
      height: 1.42,
    );
  }

  Widget _tableRow(
    BuildContext context,
    List<String> cells, {
    bool header = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: header ? context.palette.surface : null,
        border: Border(bottom: BorderSide(color: context.palette.border)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            flex: 4,
            child: AppTextWidget(
              cells[0],
              fontSize: context.sp(0.033),
              fontWeight: FontWeight.w600,
              color: context.palette.textPrimary,
              height: 1.35,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 5,
            child: AppTextWidget(
              cells[1],
              fontSize: context.sp(0.033),
              fontWeight: header ? FontWeight.w600 : FontWeight.w400,
              color: header
                  ? context.palette.textPrimary
                  : context.palette.textSecondary,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}
