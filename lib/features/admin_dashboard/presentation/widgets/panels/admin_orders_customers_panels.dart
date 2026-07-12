import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laptop_store/core/theme/design_system.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_cubit.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_state.dart';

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
          const Text('Order Management Console', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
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
                children: const [
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Order ID', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Date', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Payment', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Total', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Status', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Change Status', style: TextStyle(fontWeight: FontWeight.bold)))),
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
                          order.status,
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
                          items: const [
                            DropdownMenuItem(value: 'Pending', child: Text('Pending')),
                            DropdownMenuItem(value: 'Dispatched', child: Text('Dispatched')),
                            DropdownMenuItem(value: 'Delivered', child: Text('Delivered')),
                            DropdownMenuItem(value: 'Cancelled', child: Text('Cancelled')),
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
          const Text('Customer Accounts List', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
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
                children: const [
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Avatar', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Full Name', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Email Address', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Phone', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Status', style: TextStyle(fontWeight: FontWeight.bold)))),
                  TableCell(child: Padding(padding: EdgeInsets.all(12), child: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold)))),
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
                          c['status'],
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
                          child: Text(isBlocked ? 'Activate' : 'Block'),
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
