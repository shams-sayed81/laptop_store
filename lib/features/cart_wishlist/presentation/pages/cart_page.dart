import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/quantity_selector.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/price_widget.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/cart_cubit.dart';
import '../cubit/cart_state.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final TextEditingController _couponController = TextEditingController();

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  void _onApplyCoupon(BuildContext context) {
    context.read<CartCubit>().applyCoupon(_couponController.text);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CustomScaffold(
      safeAreaTop: true,
      safeAreaBottom: false,
      appBar: CustomAppBar(
        titleText: AppLocalizations.of(context)!.shoppingCart,
        showBackButton: false,
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.items.isEmpty) {
            return EmptyState(
              icon: Icons.shopping_cart_outlined,
              title: AppLocalizations.of(context)!.emptyCart,
              description: AppLocalizations.of(context)!.emptyCartDescription,
              actionText: AppLocalizations.of(context)!.browseMarketplace,
              onActionPressed: () => context.go('/'),
            );
          }

          if (state.activeCoupon != null && _couponController.text.isEmpty) {
            _couponController.text = state.activeCoupon!;
          }

          return Stack(
            children: [
              // Scrollable cart items list
              ListView(
                padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 200.0), // Padding to clear checkout bar and bottom nav
                children: [
                  // Cart items
                  ...state.items.map((item) => _buildCartItemCard(context, item, isDark, theme)),
                  const SizedBox(height: 20),

                  // Coupon promo code section
                  GlowContainer(
                    blurRadius: 8,
                    glowColor: state.activeCoupon != null
                        ? (isDark ? DesignSystem.darkPrimary.withOpacity(0.1) : DesignSystem.lightAccent.withOpacity(0.08))
                        : Colors.transparent,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    borderRadius: DesignSystem.borderL,
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _couponController,
                            decoration: InputDecoration(
                              hintText: AppLocalizations.of(context)!.enterCouponPlaceholder,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              hintStyle: TextStyle(
                                color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () => _onApplyCoupon(context),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: DesignSystem.borderM,
                            ),
                          ),
                          child: Text(state.activeCoupon != null 
                              ? AppLocalizations.of(context)!.applied 
                              : AppLocalizations.of(context)!.apply),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Price Breakdown
                  Text(
                    AppLocalizations.of(context)!.orderSummary,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildPriceSummary(context, state, isDark, theme),
                ],
              ),
              // Floating checkout bar
              Positioned(
                bottom: 96,
                left: 16,
                right: 16,
                child: GlassCard(
                  blur: 24,
                  opacity: 0.35,
                  borderRadius: DesignSystem.borderXL,
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.totalAmount,
                            style: TextStyle(
                              fontSize: 11,
                              color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                            ),
                          ),
                          const SizedBox(height: 2),
                          PriceWidget(price: state.total, fontSize: 18),
                        ],
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => context.push('/checkout'),
                          child: Text(AppLocalizations.of(context)!.checkout),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCartItemCard(BuildContext context, dynamic item, bool isDark, ThemeData theme) {
    final laptop = item.laptop;

    return Dismissible(
      key: Key('cart_item_${item.id}'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        context.read<CartCubit>().removeFromCart(item.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.itemRemovedFromCart),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: DesignSystem.error,
          borderRadius: DesignSystem.borderL,
        ),
        child: const Icon(Icons.delete_sweep_rounded, color: Colors.white, size: 28),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: isDark ? DesignSystem.darkSurface : Colors.white,
          borderRadius: DesignSystem.borderL,
          border: Border.all(
            color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
          ),
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Image
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(DesignSystem.radiusM),
                image: DecorationImage(
                  image: NetworkImage(laptop.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Title, Price & Selector
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    laptop.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    laptop.storeName,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      PriceWidget(price: laptop.price, fontSize: 14),
                      QuantitySelector(
                        quantity: item.quantity,
                        onChanged: (newQty) {
                          context.read<CartCubit>().changeQuantity(item.id, newQty);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceSummary(BuildContext context, CartState state, bool isDark, ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? DesignSystem.darkSurface : Colors.white,
        borderRadius: DesignSystem.borderL,
        border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          _buildSummaryRow(context, AppLocalizations.of(context)!.subtotal, state.subtotal, isDark),
          const SizedBox(height: 12),
          _buildSummaryRow(context, AppLocalizations.of(context)!.shippingFee, state.shipping, isDark, isShipping: true),
          if (state.discount > 0) ...[
            const SizedBox(height: 12),
            _buildSummaryRow(context, AppLocalizations.of(context)!.couponDiscount, -state.discount, isDark, isDiscount: true),
          ],
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.totalAmount,
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              PriceWidget(price: state.total, fontSize: 18),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSummaryRow(BuildContext context, String label, double amount, bool isDark, {bool isShipping = false, bool isDiscount = false}) {
    final theme = Theme.of(context);
    Color valueColor = isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary;

    if (isDiscount) {
      valueColor = DesignSystem.success;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
          ),
        ),
        Text(
          isDiscount 
              ? '-\$${amount.abs().toStringAsFixed(2)}'
              : (isShipping && amount == 0 ? AppLocalizations.of(context)!.free : '\$${amount.toStringAsFixed(2)}'),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isShipping && amount == 0 ? DesignSystem.success : valueColor,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
