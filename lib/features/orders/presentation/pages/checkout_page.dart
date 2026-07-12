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
import '../../../cart_wishlist/presentation/cubit/cart_state.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _addressController.text = '42 Wallaby Way, Sydney, Australia';
    _phoneController.text = '+1 (555) 902-3921';
  }

  @override
  void dispose() {
    _addressController.dispose();
    _phoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CustomScaffold(
      safeAreaTop: true,
      appBar: CustomAppBar(titleText: AppLocalizations.of(context)!.checkoutDetails),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          return Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 120.0),
                children: [
                  // Shipping details block
                  Text(
                    AppLocalizations.of(context)!.shippingInformation,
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
                        TextField(
                          controller: _addressController,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)!.deliveryAddress,
                            prefixIcon: const Icon(Icons.location_on_outlined),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)!.contactPhoneNumber,
                            prefixIcon: const Icon(Icons.phone_outlined),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _notesController,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)!.deliveryInstructionsOptional,
                            prefixIcon: const Icon(Icons.note_alt_outlined),
                            hintText: AppLocalizations.of(context)!.deliveryInstructionsHint,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Order items list preview
                  Text(
                    AppLocalizations.of(context)!.itemDetailsCount(state.items.length),
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Column(
                    children: state.items.map((item) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: isDark ? DesignSystem.darkSurface : Colors.white,
                            borderRadius: DesignSystem.borderM,
                            border: Border.all(
                              color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
                            ),
                          ),
                          padding: const EdgeInsets.all(12),
                          child: Row(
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
                              const SizedBox(width: 8),
                              PriceWidget(price: item.totalPrice, fontSize: 13),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
              // Floating Pay bar
              Positioned(
                bottom: 16,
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
                            AppLocalizations.of(context)!.grandTotal,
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
                          onPressed: () {
                            if (_addressController.text.isEmpty || _phoneController.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(AppLocalizations.of(context)!.fillShippingDetailsError)),
                              );
                              return;
                            }
                            context.push(
                              '/payment',
                              extra: {
                                'address': _addressController.text,
                                'subtotal': state.subtotal,
                                'shipping': state.shipping,
                                'discount': state.discount,
                                'total': state.total,
                              },
                            );
                          },
                          child: Text(AppLocalizations.of(context)!.proceedToPayment),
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
}
