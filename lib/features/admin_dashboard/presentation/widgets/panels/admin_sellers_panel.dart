import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laptop_store/core/theme/design_system.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_cubit.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_state.dart';

class AdminSellersPanel extends StatelessWidget {
  final AdminLoaded state;

  const AdminSellersPanel({super.key, required this.state});

  void _showAddSellerDialog(BuildContext context, bool isDark) {
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final locCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: const Text('Register New Seller Store'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Store Name')),
                TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Description')),
                TextField(controller: locCtrl, decoration: const InputDecoration(labelText: 'Location')),
                TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Email')),
                TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Phone')),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (nameCtrl.text.isNotEmpty) {
                  context.read<AdminCubit>().addSeller(
                        nameCtrl.text,
                        descCtrl.text,
                        '',
                        locCtrl.text,
                        emailCtrl.text,
                        phoneCtrl.text,
                      );
                  Navigator.pop(dialogCtx);
                }
              },
              child: const Text('Add Store'),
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
    final accentColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Seller Management', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 20),
          
          // Pending Seller Requests table
          if (state.sellerRequests.isNotEmpty) ...[
            const Text('Pending Registration Requests', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: DesignSystem.warning)),
            const SizedBox(height: 10),
            Table(
              border: TableBorder.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder, width: 1, borderRadius: BorderRadius.circular(8)),
              columnWidths: const {
                0: FlexColumnWidth(2),
                1: FlexColumnWidth(3),
                2: FlexColumnWidth(2),
                3: FlexColumnWidth(2),
                4: FlexColumnWidth(2),
              },
              children: [
                TableRow(
                  decoration: BoxDecoration(color: isDark ? DesignSystem.darkCard : Colors.grey.shade200),
                  children: const [
                    TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Store Name', style: TextStyle(fontWeight: FontWeight.bold)))),
                    TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Description', style: TextStyle(fontWeight: FontWeight.bold)))),
                    TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Email', style: TextStyle(fontWeight: FontWeight.bold)))),
                    TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Location', style: TextStyle(fontWeight: FontWeight.bold)))),
                    TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold)))),
                  ],
                ),
                ...state.sellerRequests.map((req) {
                  return TableRow(
                    children: [
                      TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(req['name']))),
                      TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(req['description'], maxLines: 1, overflow: TextOverflow.ellipsis))),
                      TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(req['email']))),
                      TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(req['location']))),
                      TableCell(
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.check_circle_outline, color: DesignSystem.success),
                                onPressed: () => context.read<AdminCubit>().approveSeller(req['id']),
                              ),
                              IconButton(
                                icon: const Icon(Icons.cancel_outlined, color: DesignSystem.error),
                                onPressed: () => context.read<AdminCubit>().rejectSeller(req['id']),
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
            const SizedBox(height: 32),
          ],

          // Active Sellers list
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Active Sellers & Storefronts', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ElevatedButton.icon(
                onPressed: () => _showAddSellerDialog(context, isDark),
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Add New Seller'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.activeSellersCount,
            itemBuilder: (ctx, idx) {
              // Extract unique stores
              final storeList = state.laptops.map((l) => l.storeId).toSet().toList();
              if (idx >= storeList.length) return const SizedBox.shrink();
              final storeId = storeList[idx];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      const Icon(Icons.storefront_rounded, size: 36, color: Colors.blueAccent),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              storeId.toUpperCase().replaceAll('_', ' '),
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const Text('Status: Active Seller | Verified Marketplace Store'),
                          ],
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => context.read<AdminCubit>().suspendSeller(storeId),
                        icon: const Icon(Icons.block, color: DesignSystem.error, size: 16),
                        label: const Text('Suspend Store', style: TextStyle(color: DesignSystem.error)),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
