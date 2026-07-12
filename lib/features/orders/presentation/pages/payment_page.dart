import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/price_widget.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../cart_wishlist/presentation/cubit/cart_cubit.dart';
import '../cubit/order_cubit.dart';
import '../cubit/order_state.dart';

class PaymentPage extends StatefulWidget {
  final Map<String, dynamic> checkoutData;

  const PaymentPage({super.key, required this.checkoutData});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String _selectedMethod = 'card';
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();

  @override
  void dispose() {
    _cardNumberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  void _onPay(BuildContext context) {
    final cartCubit = context.read<CartCubit>();
    context.read<OrderCubit>().placeOrder(
          items: cartCubit.state.items,
          subtotal: widget.checkoutData['subtotal'],
          shipping: widget.checkoutData['shipping'],
          discount: widget.checkoutData['discount'],
          total: widget.checkoutData['total'],
          paymentMethod: _selectedMethod == 'card' ? 'Credit Card' : 'Digital Wallet (Google Pay)',
          address: widget.checkoutData['address'],
        );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final total = widget.checkoutData['total'] as double;

    return BlocListener<OrderCubit, OrderState>(
      listener: (context, state) {
        if (state is OrderSuccess) {
          // Clear cart
          context.read<CartCubit>().clearCart();
          
          // Show order success dialog
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (dialogCtx) => _buildSuccessDialog(dialogCtx, state.order.id),
          );
        } else if (state is OrderError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: DesignSystem.error),
          );
        }
      },
      child: CustomScaffold(
        safeAreaTop: true,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(titleText: AppLocalizations.of(context)!.simulatedPayment),
              const SizedBox(height: 20),

              // Payment options selector
              Text(
                AppLocalizations.of(context)!.paymentMethod,
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildMethodButton(
                      id: 'card',
                      label: AppLocalizations.of(context)!.creditCard,
                      icon: Icons.credit_card_rounded,
                      isDark: isDark,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildMethodButton(
                      id: 'wallet',
                      label: AppLocalizations.of(context)!.googlePay,
                      icon: Icons.account_balance_wallet_rounded,
                      isDark: isDark,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // Method details panel
              Expanded(
                child: _selectedMethod == 'card' 
                    ? _buildCardDetailsForm(isDark, theme)
                    : _buildWalletDetails(isDark, theme),
              ),

              // Pinned bottom transaction submit button
              GlassCard(
                blur: 24,
                opacity: 0.35,
                borderRadius: DesignSystem.borderXL,
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.payingAmount,
                          style: TextStyle(
                            fontSize: 11,
                            color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                          ),
                        ),
                        const SizedBox(height: 2),
                        PriceWidget(price: total, fontSize: 18),
                      ],
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: BlocBuilder<OrderCubit, OrderState>(
                        builder: (context, state) {
                          final isLoading = state is OrderLoading;
                          return ElevatedButton(
                            onPressed: isLoading ? null : () => _onPay(context),
                            child: isLoading
                                ? const SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                                  )
                                : Text(AppLocalizations.of(context)!.confirmPayment),
                          );
                        },
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMethodButton({
    required String id,
    required String label,
    required IconData icon,
    required bool isDark,
  }) {
    final isSelected = _selectedMethod == id;
    final activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;

    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = id),
      child: GlowContainer(
        blurRadius: 6,
        glowColor: isSelected ? activeColor.withOpacity(0.2) : Colors.transparent,
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        color: isSelected 
            ? activeColor.withOpacity(0.08) 
            : (isDark ? DesignSystem.darkSurface : Colors.white),
        border: Border.all(
          color: isSelected ? activeColor : (isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
          width: 1.5,
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? activeColor : (isDark ? Colors.white54 : Colors.black54)),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? activeColor : (isDark ? Colors.white70 : Colors.black87),
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardDetailsForm(bool isDark, ThemeData theme) {
    return ListView(
      children: [
        // Credit card graphic
        Container(
          height: 180,
          decoration: BoxDecoration(
            gradient: isDark ? DesignSystem.darkPrimaryGradient : DesignSystem.lightPrimaryGradient,
            borderRadius: DesignSystem.borderXXL,
            boxShadow: isDark ? DesignSystem.darkGlowCyan : [],
          ),
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppLocalizations.of(context)!.voltluxeCard,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 2, fontSize: 13),
                  ),
                  const Icon(Icons.nfc_rounded, color: Colors.white, size: 28),
                ],
              ),
              Text(
                _cardNumberController.text.isEmpty ? '•••• •••• •••• ••••' : _cardNumberController.text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppLocalizations.of(context)!.cardholder, style: const TextStyle(color: Colors.white54, fontSize: 9)),
                      const SizedBox(height: 2),
                      Text(AppLocalizations.of(context)!.cardholderName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppLocalizations.of(context)!.expires, style: const TextStyle(color: Colors.white54, fontSize: 9)),
                      const SizedBox(height: 2),
                      Text(
                        _expiryController.text.isEmpty ? 'MM/YY' : _expiryController.text,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
        ),
        const SizedBox(height: 28),

        // Inputs
        TextField(
          controller: _cardNumberController,
          keyboardType: TextInputType.number,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: AppLocalizations.of(context)!.cardNumber,
            prefixIcon: const Icon(Icons.credit_card_rounded),
            hintText: 'xxxx xxxx xxxx xxxx',
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _expiryController,
                keyboardType: TextInputType.datetime,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.expirationDate,
                  hintText: 'MM/YY',
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextField(
                controller: _cvvController,
                keyboardType: TextInputType.number,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.cvv,
                  hintText: 'xxx',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWalletDetails(bool isDark, ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.02),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.contactless_rounded,
              size: 70,
              color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            AppLocalizations.of(context)!.googlePayCheckoutTitle,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Text(
              AppLocalizations.of(context)!.googlePayCheckoutDescription,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                fontSize: 12,
                height: 1.4,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSuccessDialog(BuildContext dialogContext, String orderId) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: DesignSystem.borderXXL,
        side: isDark ? const BorderSide(color: DesignSystem.darkBorder) : BorderSide.none,
      ),
      backgroundColor: isDark ? DesignSystem.darkSurface : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: DesignSystem.success.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                size: 50,
                color: DesignSystem.success,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              AppLocalizations.of(context)!.orderPlacedSuccessfully,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)!.orderTransactionCode(orderId),
              style: TextStyle(
                color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  // Pop dialog
                  Navigator.of(dialogContext).pop();
                  // Go to Orders list
                  context.go('/orders');
                },
                child: Text(AppLocalizations.of(context)!.trackOrder),
              ),
            )
          ],
        ),
      ),
    );
  }
}
