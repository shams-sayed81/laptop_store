import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laptop_store/core/theme/design_system.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_cubit.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_state.dart';
import 'package:laptop_store/l10n/app_localizations.dart';

class AdminOrdersPanel extends StatelessWidget {
  final AdminLoaded state;

  const AdminOrdersPanel({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppLocalizations.of(context)!.orderManagementConsole, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 20),
          Table(
            border: TableBorder.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder, width: 1, borderRadius: BorderRadius.circular(8)),
            columnWidths: const {
              0: FlexColumnWidth(1.5),
              1: FlexColumnWidth(1.2),
              2: FlexColumnWidth(1.5),
              3: FlexColumnWidth(1.2),
              4: FlexColumnWidth(1.5),
              5: FlexColumnWidth(1.5),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(color: isDark ? DesignSystem.darkCard : Colors.grey.shade200),
                children: [
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.orderIdCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.dateCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.paymentCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.totalCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.statusCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.changeStatusCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                ],
              ),
              ...state.orders.map((order) {
                return TableRow(
                  children: [
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(order.id, style: const TextStyle(fontWeight: FontWeight.bold)))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(order.createdAt.toString().substring(0, 10)))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(order.paymentMethod))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text('\$${order.total.toStringAsFixed(2)}'))),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          order.status == 'Pending'
                              ? AppLocalizations.of(context)!.setPending
                              : (order.status == 'Dispatched'
                                  ? AppLocalizations.of(context)!.setDispatched
                                  : (order.status == 'Delivered'
                                      ? AppLocalizations.of(context)!.setDelivered
                                      : (order.status == 'Cancelled'
                                          ? AppLocalizations.of(context)!.cancelOrder
                                          : order.status))),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: order.status == 'Delivered'
                                ? DesignSystem.success
                                : (order.status == 'Cancelled' ? DesignSystem.error : DesignSystem.warning),
                          ),
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: DropdownButton<String>(
                          value: order.status,
                          underline: const SizedBox.shrink(),
                          onChanged: (val) {
                            if (val != null) {
                              context.read<AdminCubit>().updateOrderStatus(order.id, val);
                            }
                          },
                          items: [
                            DropdownMenuItem(value: 'Pending', child: Text(AppLocalizations.of(context)!.setPending)),
                            DropdownMenuItem(value: 'Dispatched', child: Text(AppLocalizations.of(context)!.setDispatched)),
                            DropdownMenuItem(value: 'Delivered', child: Text(AppLocalizations.of(context)!.setDelivered)),
                            DropdownMenuItem(value: 'Cancelled', child: Text(AppLocalizations.of(context)!.cancelOrder)),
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

class AdminCustomersPanel extends StatelessWidget {
  final AdminLoaded state;

  const AdminCustomersPanel({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppLocalizations.of(context)!.customerAccountsList, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 20),
          Table(
            border: TableBorder.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder, width: 1, borderRadius: BorderRadius.circular(8)),
            columnWidths: const {
              0: FlexColumnWidth(1),
              1: FlexColumnWidth(2),
              2: FlexColumnWidth(2.5),
              3: FlexColumnWidth(2),
              4: FlexColumnWidth(1.5),
              5: FlexColumnWidth(1.8),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(color: isDark ? DesignSystem.darkCard : Colors.grey.shade200),
                children: [
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.avatarCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.fullNameCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.emailAddressCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.phoneCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.statusCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(AppLocalizations.of(context)!.actionsCol, style: const TextStyle(fontWeight: FontWeight.bold)))),
                ],
              ),
              ...state.customers.map((c) {
                final isBlocked = c['status'] == 'Blocked';
                return TableRow(
                  children: [
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: CircleAvatar(backgroundImage: NetworkImage(c['avatarUrl']), radius: 16),
                      ),
                    ),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(c['name']))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(c['email']))),
                    TableCell(child: Padding(padding: const EdgeInsets.all(12), child: Text(c['phone']))),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          isBlocked ? AppLocalizations.of(context)!.blocked : AppLocalizations.of(context)!.active,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isBlocked ? DesignSystem.error : DesignSystem.success,
                          ),
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: ElevatedButton(
                          onPressed: () => context.read<AdminCubit>().toggleCustomerBlock(c['id']),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isBlocked ? DesignSystem.success : DesignSystem.error,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                          child: Text(isBlocked ? AppLocalizations.of(context)!.activate : AppLocalizations.of(context)!.block),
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
