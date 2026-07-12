import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laptop_store/core/theme/design_system.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_cubit.dart';
import 'package:laptop_store/features/admin_dashboard/presentation/cubit/admin_state.dart';

class AdminBannersPanel extends StatefulWidget {
  final AdminLoaded state;

  const AdminBannersPanel({super.key, required this.state});

  @override
  State<AdminBannersPanel> createState() => _AdminBannersPanelState();
}

class _AdminBannersPanelState extends State<AdminBannersPanel> {
  final _bannerTitleController = TextEditingController();
  final _bannerSubtitleController = TextEditingController();
  final _bannerImageController = TextEditingController();
  final _bannerTagController = TextEditingController();

  @override
  void dispose() {
    _bannerTitleController.dispose();
    _bannerSubtitleController.dispose();
    _bannerImageController.dispose();
    _bannerTagController.dispose();
    super.dispose();
  }

  void _showAddBannerDialog(BuildContext context, bool isDark) {
    _bannerTitleController.clear();
    _bannerSubtitleController.clear();
    _bannerImageController.clear();
    _bannerTagController.clear();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: const Text('Add Homepage Slider Banner'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: _bannerTitleController, decoration: const InputDecoration(labelText: 'Title')),
                TextField(controller: _bannerSubtitleController, decoration: const InputDecoration(labelText: 'Subtitle')),
                TextField(controller: _bannerImageController, decoration: const InputDecoration(labelText: 'Image Link (Unsplash)')),
                TextField(controller: _bannerTagController, decoration: const InputDecoration(labelText: 'Action Tag (e.g. Shop now)')),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (_bannerTitleController.text.isNotEmpty) {
                  context.read<AdminCubit>().addBanner(
                        _bannerTitleController.text,
                        _bannerSubtitleController.text,
                        _bannerImageController.text.isNotEmpty
                            ? _bannerImageController.text
                            : 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=800',
                        _bannerTagController.text.isNotEmpty ? _bannerTagController.text : 'Discover',
                      );
                  Navigator.pop(dialogCtx);
                }
              },
              child: const Text('Add Banner'),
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
              const Text('Homepage Banners Manager', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              ElevatedButton.icon(
                onPressed: () => _showAddBannerDialog(context, isDark),
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Add Slider Banner'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.state.banners.length,
            itemBuilder: (context, index) {
              final b = widget.state.banners[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Row(
                  children: [
                    Container(
                      width: 150,
                      height: 90,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
                        image: DecorationImage(image: NetworkImage(b['imageUrl'] ?? ''), fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(b['title'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text(b['subtitle'] ?? '', style: const TextStyle(fontSize: 13)),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(color: Colors.blueAccent.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
                            child: Text(b['tag'] ?? '', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_upward_rounded),
                          onPressed: index == 0 ? null : () => context.read<AdminCubit>().reorderBanners(index, index - 1),
                        ),
                        IconButton(
                          icon: const Icon(Icons.arrow_downward_rounded),
                          onPressed: index == widget.state.banners.length - 1 ? null : () => context.read<AdminCubit>().reorderBanners(index, index + 1),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: DesignSystem.error),
                      onPressed: () => context.read<AdminCubit>().deleteBanner(index),
                    ),
                    const SizedBox(width: 16),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
