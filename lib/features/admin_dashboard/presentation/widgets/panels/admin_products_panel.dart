import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laptop_store/core/theme/design_system.dart';
import 'package:laptop_store/features/catalog/domain/entities/laptop.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_cubit.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_state.dart';
import 'package:laptop_store/l10n/app_localizations.dart';

class AdminProductsPanel extends StatelessWidget {
  final AdminLoaded state;

  const AdminProductsPanel({super.key, required this.state});

  void _showEditProductPriceDialog(BuildContext context, Laptop laptop, bool isDark) {
    final priceCtrl = TextEditingController(text: laptop.price.toString());

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.editPriceTitle(laptop.name)),
          content: TextField(
            controller: priceCtrl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: AppLocalizations.of(context)!.priceLabel),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: Text(AppLocalizations.of(context)!.cancel)),
            ElevatedButton(
              onPressed: () {
                final price = double.tryParse(priceCtrl.text);
                if (price != null) {
                  context.read<AdminCubit>().editProductPrice(laptop.id, price);
                  Navigator.pop(dialogCtx);
                }
              },
              child: Text(AppLocalizations.of(context)!.save),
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
          Text(AppLocalizations.of(context)!.productManagement, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 20),
          Table(
            border: TableBorder.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder, width: 1, borderRadius: BorderRadius.circular(8)),
            columnWidths: const {
              0: FlexColumnWidth(1),
              1: FlexColumnWidth(3),
              2: FlexColumnWidth(1.5),
              3: FlexColumnWidth(1.2),
              4: FlexColumnWidth(1.2),
              5: FlexColumnWidth(2),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(color: isDark ? DesignSystem.darkCard : Colors.grey.shade200),
                children: [
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.brandName, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.laptopModelName, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.store, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.price, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.stock, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.actionsCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                ],
              ),
              ...state.laptops.map((laptop) {
                return TableRow(
                  children: [
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(laptop.brand))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(laptop.name))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(laptop.storeName))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text('\$${laptop.price}'))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text('${laptop.stockCount}'))),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Row(
                          children: [
                            IconButton(
                              tooltip: AppLocalizations.of(context)!.featureHotDeal,
                              icon: Icon(
                                laptop.isHotDeal ? Icons.star : Icons.star_border,
                                color: Colors.amber,
                              ),
                              onPressed: () => context.read<AdminCubit>().featureProduct(laptop.id, !laptop.isHotDeal),
                            ),
                            IconButton(
                              tooltip: AppLocalizations.of(context)!.adjustPrice,
                              icon: const Icon(Icons.edit_note, color: Colors.blue),
                              onPressed: () => _showEditProductPriceDialog(context, laptop, isDark),
                            ),
                            IconButton(
                              tooltip: AppLocalizations.of(context)!.deleteProduct,
                              icon: const Icon(Icons.delete_outline, color: DesignSystem.error),
                              onPressed: () => context.read<AdminCubit>().deleteProduct(laptop.id),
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
