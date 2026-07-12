import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laptop_store/core/theme/design_system.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_cubit.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_state.dart';
import 'package:laptop_store/l10n/app_localizations.dart';

class AdminCouponsPanel extends StatefulWidget {
  final AdminLoaded state;

  const AdminCouponsPanel({super.key, required this.state});

  @override
  State<AdminCouponsPanel> createState() => _AdminCouponsPanelState();
}

class _AdminCouponsPanelState extends State<AdminCouponsPanel> {
  final _couponCodeController = TextEditingController();
  final _couponDiscountController = TextEditingController();
  String _couponType = 'percentage';

  @override
  void dispose() {
    _couponCodeController.dispose();
    _couponDiscountController.dispose();
    super.dispose();
  }

  void _showAddCouponDialog(BuildContext context, bool isDark) {
    _couponCodeController.clear();
    _couponDiscountController.clear();
    _couponType = 'percentage';

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.addCouponPromoCode),
          content: StatefulBuilder(
            builder: (ctx, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: _couponCodeController, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.promoCodePlaceholder)),
                  const SizedBox(height: 8),
                  TextField(controller: _couponDiscountController, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: AppLocalizations.of(context)!.discountValue)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(AppLocalizations.of(context)!.couponType),
                      ChoiceChip(
                        label: Text(AppLocalizations.of(context)!.percentage),
                        selected: _couponType == 'percentage',
                        onSelected: (sel) => setState(() => _couponType = 'percentage'),
                      ),
                      ChoiceChip(
                        label: Text(AppLocalizations.of(context)!.fixedAmount),
                        selected: _couponType == 'fixed',
                        onSelected: (sel) => setState(() => _couponType = 'fixed'),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: Text(AppLocalizations.of(context)!.cancel)),
            ElevatedButton(
              onPressed: () {
                final discount = double.tryParse(_couponDiscountController.text);
                if (_couponCodeController.text.isNotEmpty && discount != null) {
                  context.read<AdminCubit>().addCoupon(
                        _couponCodeController.text,
                        discount,
                        _couponType,
                        true,
                        DateTime.now().add(const Duration(days: 30)),
                      );
                  Navigator.pop(dialogCtx);
                }
              },
              child: Text(AppLocalizations.of(context)!.generate),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppLocalizations.of(context)!.marketplaceCouponsCodeManager, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              ElevatedButton.icon(
                onPressed: () => _showAddCouponDialog(context, isDark),
                icon: const Icon(Icons.add, size: 16),
                label: Text(AppLocalizations.of(context)!.generateCoupon),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Table(
            border: TableBorder.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder, width: 1, borderRadius: BorderRadius.circular(8)),
            columnWidths: const {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(1.5),
              2: FlexColumnWidth(1.5),
              3: FlexColumnWidth(1.5),
              4: FlexColumnWidth(2.5),
              5: FlexColumnWidth(2),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(color: isDark ? DesignSystem.darkCard : Colors.grey.shade200),
                children: [
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.promoCode, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.discount, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.couponTypeCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.statusCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.expiryCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.actionsCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                ],
              ),
              ...widget.state.coupons.map((coupon) {
                final isExpired = (coupon['expiryDate'] as DateTime).isBefore(DateTime.now());
                final statusStr = isExpired
                    ? AppLocalizations.of(context)!.expired
                    : (coupon['isActive'] ? AppLocalizations.of(context)!.active : AppLocalizations.of(context)!.inactive);
                final statusColor = isExpired ? DesignSystem.error : (coupon['isActive'] ? DesignSystem.success : DesignSystem.warning);

                return TableRow(
                  children: [
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(coupon['code'], style: const TextStyle(fontWeight: FontWeight.bold)))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(coupon['type'] == 'percentage' ? '${coupon['discount']}%' : '\$${coupon['discount']}'))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(coupon['type'].toString().toUpperCase()))),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          statusStr,
                          style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(coupon['expiryDate'].toString().substring(0, 10)))),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Row(
                          children: [
                            IconButton(
                              tooltip: AppLocalizations.of(context)!.toggleStatus,
                              icon: Icon(coupon['isActive'] ? Icons.visibility : Icons.visibility_off, color: Colors.blue),
                              onPressed: () => context.read<AdminCubit>().toggleCouponActive(coupon['code']),
                            ),
                            IconButton(
                              tooltip: AppLocalizations.of(context)!.forceExpire,
                              icon: const Icon(Icons.lock_clock, color: Colors.orange),
                              onPressed: () => context.read<AdminCubit>().expireCoupon(coupon['code']),
                            ),
                            IconButton(
                              tooltip: AppLocalizations.of(context)!.delete,
                              icon: const Icon(Icons.delete_outline, color: DesignSystem.error),
                              onPressed: () => context.read<AdminCubit>().deleteCoupon(coupon['code']),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}
