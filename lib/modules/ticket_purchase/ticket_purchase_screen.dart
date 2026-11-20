import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/models/ticket_doc.dart';
import 'package:gathera/data/money.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/booking_states.dart';
import 'package:get/get.dart';

class TicketPurchaseScreen extends GetView<TicketPurchaseController> {
  const TicketPurchaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const AppBackButton(),
                  SizedBox(width: context.wp(0.04)),
                  AppTextWidget(
                    AppStrings.tickets,
                    fontSize: context.sp(0.05),
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.02)),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const BookingLoading();
                  }
                  if (controller.hasError.value) {
                    return BookingError(onRetry: controller.retry);
                  }
                  if (controller.tickets.isEmpty) {
                    return const BookingEmpty(
                      message: AppStrings.noTicketsAvailable,
                    );
                  }
                  return ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.only(bottom: context.hp(0.02)),
                    itemCount: controller.tickets.length,
                    separatorBuilder: (_, __) =>
                        SizedBox(height: context.hp(0.016)),
                    itemBuilder: (BuildContext context, int index) {
                      final TicketDoc t = controller.tickets[index];
                      return _TicketCard(
                        ticket: t,
                        onTap: () => controller.openTicketDetail(t),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TicketCard extends StatelessWidget {
  final TicketDoc ticket;
  final VoidCallback onTap;

  const _TicketCard({required this.ticket, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bool soldOut = ticket.isSoldOut;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: context.symmetricPadding(horizontal: 0.04, vertical: 0.02),
        decoration: BoxDecoration(
          color: context.palette.tint(Color(0xFFFFFDF8)),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: context.palette.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: AppTextWidget(
                    ticket.name,
                    fontSize: context.sp(0.04),
                    fontWeight: FontWeight.w700,
                    color: context.palette.textPrimary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (ticket.type.isNotEmpty)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.wp(0.03),
                      vertical: context.hp(0.004),
                    ),
                    decoration: BoxDecoration(
                      color: context.palette.tint(AppColors.softCream),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: context.palette.border),
                    ),
                    child: AppTextWidget(
                      ticket.type,
                      fontSize: context.sp(0.026),
                      color: context.palette.textPrimary,
                    ),
                  ),
              ],
            ),
            SizedBox(height: context.hp(0.01)),
            Row(
              children: <Widget>[
                AppTextWidget(
                  ticket.price == null
                      ? AppStrings.priceUnavailable
                      : Money.format(ticket.price, ticket.currency),
                  fontSize: context.sp(0.042),
                  fontWeight: FontWeight.w700,
                  color: context.palette.textPrimary,
                ),
                const Spacer(),
                _AvailabilityPill(soldOut: soldOut, ticket: ticket),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AvailabilityPill extends StatelessWidget {
  final bool soldOut;
  final TicketDoc ticket;

  const _AvailabilityPill({required this.soldOut, required this.ticket});

  @override
  Widget build(BuildContext context) {
    final String label = soldOut
        ? AppStrings.soldOutLabel
        : (ticket.availability.isNotEmpty
              ? ticket.availability
              : (ticket.remaining != null ? '${ticket.remaining} left' : ''));
    if (label.isEmpty) {
      return const SizedBox.shrink();
    }
    final Color color = soldOut ? AppColors.softCoral : AppColors.successGreen;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(0.03),
        vertical: context.hp(0.004),
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: AppTextWidget(
        label,
        fontSize: context.sp(0.026),
        fontWeight: FontWeight.w500,
        color: color,
      ),
    );
  }
}
