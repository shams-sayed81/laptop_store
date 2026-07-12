import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laptop_store/core/theme/design_system.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_cubit.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_state.dart';

class AdminCategoriesBrandsPanel extends StatefulWidget {
  final AdminLoaded state;

  const AdminCategoriesBrandsPanel({super.key, required this.state});

  @override
  State<AdminCategoriesBrandsPanel> createState() => _AdminCategoriesBrandsPanelState();
}

class _AdminCategoriesBrandsPanelState extends State<AdminCategoriesBrandsPanel> {
  final _catNameController = TextEditingController();
  final _catIconController = TextEditingController();
  final _brandNameController = TextEditingController();
  final _brandLogoController = TextEditingController();

  @override
  void dispose() {
    _catNameController.dispose();
    _catIconController.dispose();
    _brandNameController.dispose();
    _brandLogoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Categories
          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Categories Management', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _catNameController,
                            decoration: const InputDecoration(labelText: 'Name', hintText: 'e.g. Workstation'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _catIconController,
                            decoration: const InputDecoration(labelText: 'Icon', hintText: 'e.g. computer'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        IconButton.filled(
                          onPressed: () {
                            if (_catNameController.text.isNotEmpty) {
                              context.read<AdminCubit>().addCategory(_catNameController.text, _catIconController.text);
                              _catNameController.clear();
                              _catIconController.clear();
                            }
                          },
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: widget.state.categories.length,
                      itemBuilder: (ctx, idx) {
                        final cat = widget.state.categories[idx];
                        return ListTile(
                          title: Text(cat.name),
                          subtitle: Text('Icon: ${cat.iconName} | Products Count: ${cat.laptopCount}'),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline, color: DesignSystem.error),
                            onPressed: () => context.read<AdminCubit>().deleteCategory(cat.id),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 24),

          // Brands
          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Brands Management', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _brandNameController,
                            decoration: const InputDecoration(labelText: 'Brand Name', hintText: 'e.g. Acer'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _brandLogoController,
                            decoration: const InputDecoration(labelText: 'Logo URL', hintText: 'Optional logo link'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        IconButton.filled(
                          onPressed: () {
                            if (_brandNameController.text.isNotEmpty) {
                              context.read<AdminCubit>().addBrand(_brandNameController.text, _brandLogoController.text);
                              _brandNameController.clear();
                              _brandLogoController.clear();
                            }
                          },
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: widget.state.brands.length,
                      itemBuilder: (ctx, idx) {
                        final b = widget.state.brands[idx];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage(b.logoUrl),
                            radius: 18,
                          ),
                          title: Text(b.name),
                          subtitle: Text('Products count: ${b.laptopCount}'),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline, color: DesignSystem.error),
                            onPressed: () => context.read<AdminCubit>().deleteBrand(b.id),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
