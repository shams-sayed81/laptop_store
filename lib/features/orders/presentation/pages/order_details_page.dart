import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/mock/mock_database.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../core/widgets/price_widget.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../reviews/presentation/widgets/review_status_badge.dart';
import '../../../reviews/presentation/cubit/pending_reviews_cubit.dart';
import '../../../../core/di/injection.dart';
import '../../../reviews/domain/repositories/review_repository.dart';
import '../../../reviews/domain/entities/user_review.dart';

class OrderDetailsPage extends StatefulWidget {
  final String orderId;

  const OrderDetailsPage({super.key, required this.orderId});

  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;

    // Load order from database
    final order = MockDatabase.orders.firstWhere(
      (o) => o.id == widget.orderId,
      orElse: () => MockDatabase.orders.isNotEmpty ? MockDatabase.orders.first : throw Exception('Order not found'),
    );

    return CustomScaffold(
      safeAreaTop: true,
      appBar: CustomAppBar(titleText: order.id),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Timeline Step tracker
          Text(
            AppLocalizations.of(context)!.deliveryStatus,
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          GlowContainer(
            blurRadius: 8,
            glowColor: isDark ? DesignSystem.darkPrimary.withOpacity(0.02) : Colors.black.withOpacity(0.01),
            padding: const EdgeInsets.all(20.0),
            borderRadius: DesignSystem.borderL,
            child: Column(
              children: [
                _buildTimelineStep(context, AppLocalizations.of(context)!.orderPlacedTitle, AppLocalizations.of(context)!.orderPlacedDescription, order.createdAt, true, isDark),
                _buildTimelineDivider(true, isDark),
                _buildTimelineStep(
                  context,
                  AppLocalizations.of(context)!.dispatchedTitle,
                  AppLocalizations.of(context)!.dispatchedDescription,
                  order.createdAt.add(const Duration(minutes: 30)),
                  order.status == 'Dispatched' || order.status == 'Delivered',
                  isDark,
                ),
                _buildTimelineDivider(order.status == 'Dispatched' || order.status == 'Delivered', isDark),
                _buildTimelineStep(
                  context,
                  AppLocalizations.of(context)!.deliveredTitle,
                  AppLocalizations.of(context)!.deliveredDescription,
                  order.createdAt.add(const Duration(hours: 2)),
                  order.status == 'Delivered',
                  isDark,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Items Preview
          Text(
            AppLocalizations.of(context)!.orderRecap,
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...order.items.map((item) {
            final key = '${order.id}:${item.id}';
            final isReviewed = MockDatabase.reviewedOrderItems.contains(key);
            final isEdited = MockDatabase.userReviews.any((r) => r.orderId == order.id && r.itemId == item.id && r.status == ReviewEditStatus.reviewEdited);
            
            ReviewItemStatus reviewStatus = ReviewItemStatus.waitingForReview;
            if (isReviewed) {
              reviewStatus = isEdited ? ReviewItemStatus.reviewEdited : ReviewItemStatus.reviewed;
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: isDark ? DesignSystem.darkSurface : Colors.white,
                  borderRadius: DesignSystem.borderM,
                  border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
                ),
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            item.laptop.imageUrl,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.laptop.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                AppLocalizations.of(context)!.quantityAndPrice(item.quantity, '\$${item.laptop.price.toStringAsFixed(0)}'),
                                style: TextStyle(
                                  color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        PriceWidget(price: item.totalPrice, fontSize: 13),
                      ],
                    ),
                    if (order.status == 'Delivered') ...[
                      const SizedBox(height: 12),
                      const Divider(height: 1),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ReviewStatusBadge(status: reviewStatus),
                          if (!isReviewed)
                            TextButton.icon(
                              onPressed: () async {
                                final uri = Uri(
                                  path: '/review/${item.laptop.id}',
                                  queryParameters: {
                                    'orderId': order.id,
                                    'itemId': item.id,
                                    'laptopName': item.laptop.name,
                                    'imageUrl': item.laptop.imageUrl,
                                  },
                                );
                                await context.push(uri.toString());
                                setState(() {});
                                if (mounted) {
                                  context.read<PendingReviewsCubit>().refresh();
                                }
                              },
                              icon: const Icon(Icons.rate_review_rounded, size: 16),
                              label: Text(AppLocalizations.of(context)!.writeReviewButton, style: const TextStyle(fontSize: 12)),
                              style: TextButton.styleFrom(
                                foregroundColor: activeColor,
                              ),
                            )
                          else ...[
                            Row(
                              children: [
                                TextButton.icon(
                                  onPressed: () async {
                                    final review = MockDatabase.userReviews.firstWhere(
                                      (r) => r.orderId == order.id && r.itemId == item.id,
                                    );
                                    final uri = Uri(
                                      path: '/review/${item.laptop.id}',
                                      queryParameters: {
                                        'orderId': order.id,
                                        'itemId': item.id,
                                        'laptopName': item.laptop.name,
                                        'imageUrl': item.laptop.imageUrl,
                                      },
                                    );
                                    await context.push(uri.toString(), extra: review);
                                    setState(() {});
                                    if (mounted) {
                                      context.read<PendingReviewsCubit>().refresh();
                                    }
                                  },
                                  icon: const Icon(Icons.edit_rounded, size: 16),
                                  label: Text(AppLocalizations.of(context)!.editButton, style: const TextStyle(fontSize: 12)),
                                  style: TextButton.styleFrom(
                                    foregroundColor: activeColor,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                TextButton.icon(
                                  onPressed: () async {
                                    final review = MockDatabase.userReviews.firstWhere(
                                      (r) => r.orderId == order.id && r.itemId == item.id,
                                    );
                                    final confirm = await showDialog<bool>(
                                      context: context,
                                      builder: (ctx) => AlertDialog(
                                        title: Text(AppLocalizations.of(context)!.deleteReviewTitle),
                                        content: Text(AppLocalizations.of(context)!.deleteReviewConfirmation),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.pop(ctx, false),
                                            child: Text(AppLocalizations.of(context)!.cancelButton),
                                          ),
                                          TextButton(
                                            onPressed: () => Navigator.pop(ctx, true),
                                            style: TextButton.styleFrom(foregroundColor: DesignSystem.error),
                                            child: Text(AppLocalizations.of(context)!.deleteButton),
                                          ),
                                        ],
                                      ),
                                    );
                                    if (confirm == true) {
                                      await getIt<ReviewRepository>().deleteReview(review.id);
                                      setState(() {});
                                      if (mounted) {
                                        context.read<PendingReviewsCubit>().refresh();
                                      }
                                    }
                                  },
                                  icon: const Icon(Icons.delete_outline_rounded, size: 16),
                                  label: Text(AppLocalizations.of(context)!.deleteButton, style: const TextStyle(fontSize: 12)),
                                  style: TextButton.styleFrom(foregroundColor: DesignSystem.error),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 24),

          // Delivery info card
          Text(
            AppLocalizations.of(context)!.destinationDetails,
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: isDark ? DesignSystem.darkSurface : Colors.white,
              borderRadius: DesignSystem.borderL,
              border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 18),
                    const SizedBox(width: 8),
                    Text(AppLocalizations.of(context)!.shippingAddress, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  order.address,
                  style: TextStyle(
                    color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.credit_card_outlined, size: 18),
                    const SizedBox(width: 8),
                    Text(AppLocalizations.of(context)!.billingSummary, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 12),
                 _buildBillingRow(AppLocalizations.of(context)!.subtotal, order.subtotal, isDark),
                const SizedBox(height: 8),
                _buildBillingRow(AppLocalizations.of(context)!.shippingFee, order.shipping, isDark),
                const SizedBox(height: 8),
                _buildBillingRow(AppLocalizations.of(context)!.discountApplied, -order.subtotal * 0.2, isDark, isDiscount: true),
                const SizedBox(height: 12),
                const Divider(),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(AppLocalizations.of(context)!.totalAmountPaid, style: const TextStyle(fontWeight: FontWeight.bold)),
                    PriceWidget(price: order.total, fontSize: 15),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineStep(
    BuildContext context,
    String title,
    String description,
    DateTime time,
    bool isCompleted,
    bool isDark,
  ) {
    final theme = Theme.of(context);
    final activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;
    final inactiveColor = isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Indicator dot
        Container(
          width: 20,
          height: 20,
          margin: const EdgeInsets.only(top: 2),
          decoration: BoxDecoration(
            color: isCompleted ? activeColor : Colors.transparent,
            shape: BoxShape.circle,
            border: Border.all(
              color: isCompleted ? activeColor : inactiveColor,
              width: 2,
            ),
            boxShadow: isCompleted && isDark
                ? [
                    BoxShadow(
                      color: activeColor.withOpacity(0.35),
                      blurRadius: 6,
                    )
                  ]
                : [],
          ),
          child: isCompleted
              ? const Icon(Icons.check, size: 10, color: Colors.black)
              : null,
        ),
        const SizedBox(width: 16),
        // Texts
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isCompleted ? (isDark ? Colors.white : Colors.black) : (isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                  fontSize: 11,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          DateFormat('hh:mm a', Localizations.localeOf(context).languageCode).format(time),
          style: TextStyle(
            fontSize: 10,
            color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
          ),
        )
      ],
    );
  }

  Widget _buildTimelineDivider(bool isCompleted, bool isDark) {
    final activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;
    final inactiveColor = isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder;

    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(left: 9.0),
        width: 2,
        height: 24,
        color: isCompleted ? activeColor : inactiveColor,
      ),
    );
  }

  Widget _buildBillingRow(String label, double val, bool isDark, {bool isDiscount = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary, fontSize: 12)),
        Text(
          isDiscount ? '-\$${val.abs().toStringAsFixed(2)}' : '\$${val.toStringAsFixed(2)}',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isDiscount ? DesignSystem.success : (isDark ? Colors.white : Colors.black),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
