import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/mock/mock_database.dart';
import '../../domain/entities/store.dart';

class StoreMapItem {
  final Store store;
  final Offset position;
  final String address;
  final String distance;
  final String hours;
  final String phone;

  StoreMapItem({
    required this.store,
    required this.position,
    required this.address,
    required this.distance,
    required this.hours,
    required this.phone,
  });
}

class NearbyStoresPage extends StatefulWidget {
  const NearbyStoresPage({super.key});

  @override
  State<NearbyStoresPage> createState() => _NearbyStoresPageState();
}

class _NearbyStoresPageState extends State<NearbyStoresPage> {
  late final List<StoreMapItem> _mapItems;
  StoreMapItem? _selectedItem;

  @override
  void initState() {
    super.initState();
    final allStores = MockDatabase.stores;
    
    _mapItems = [
      StoreMapItem(
        store: allStores.firstWhere((s) => s.id == 'store_alpha'),
        position: const Offset(120, 100),
        address: '120 Broadway, New York, NY 10271',
        distance: '1.2 miles',
        hours: '9:00 AM - 9:00 PM',
        phone: '+1 (212) 555-0199',
      ),
      StoreMapItem(
        store: allStores.firstWhere((s) => s.id == 'store_nexus'),
        position: const Offset(280, 180),
        address: '45 Rockefeller Plaza, New York, NY 10111',
        distance: '2.8 miles',
        hours: '10:00 AM - 8:00 PM',
        phone: '+1 (212) 555-0211',
      ),
      StoreMapItem(
        store: allStores.firstWhere((s) => s.id == 'store_matrix'),
        position: const Offset(80, 240),
        address: '58 Fulton St, New York, NY 10038',
        distance: '4.5 miles',
        hours: '10:00 AM - 7:00 PM',
        phone: '+1 (212) 555-0344',
      ),
    ];

    _selectedItem = _mapItems[0];
  }

  void _getDirections(StoreMapItem item) async {
    final query = Uri.encodeComponent('${item.store.name}, ${item.address}');
    final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$query');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.cannotOpenDirections)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 800;

    return CustomScaffold(
      safeAreaTop: true,
      safeAreaBottom: false,
      appBar: CustomAppBar(
        titleText: AppLocalizations.of(context)!.findNearbyStores,
        showBackButton: true,
      ),
      body: isDesktop
          ? Row(
              children: [
                Expanded(
                  flex: 4,
                  child: _buildMapSection(isDark),
                ),
                Expanded(
                  flex: 3,
                  child: _buildListSection(isDark, theme),
                ),
              ],
            )
          : Column(
              children: [
                Expanded(
                  flex: 5,
                  child: _buildMapSection(isDark),
                ),
                Expanded(
                  flex: 4,
                  child: _buildListSection(isDark, theme),
                ),
              ],
            ),
    );
  }

  Widget _buildMapSection(bool isDark) {
    return Container(
      margin: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(DesignSystem.borderXXL.topRight.x),
        border: Border.all(
          color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
          width: 1.5,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(DesignSystem.borderXXL.topRight.x - 1.5),
        child: InteractiveViewer(
          maxScale: 3.0,
          minScale: 0.8,
          boundaryMargin: const EdgeInsets.all(50),
          child: Stack(
            children: [
              // Custom map drawing
              Positioned.fill(
                child: CustomPaint(
                  painter: MockMapPainter(isDark: isDark),
                ),
              ),
              // User location pulsing marker
              const Positioned(
                left: 200,
                top: 150,
                child: UserLocationMarker(),
              ),
              // Store pins
              ..._mapItems.map((item) {
                final isSelected = _selectedItem?.store.id == item.store.id;
                return Positioned(
                  left: item.position.dx,
                  top: item.position.dy,
                  child: StorePinMarker(
                    isSelected: isSelected,
                    isDark: isDark,
                    onTap: () {
                      setState(() {
                        _selectedItem = item;
                      });
                    },
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildListSection(bool isDark, ThemeData theme) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            AppLocalizations.of(context)!.partnerStoresNearYou,
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        ..._mapItems.map((item) {
          final isSelected = _selectedItem?.store.id == item.store.id;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedItem = item;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: isSelected
                      ? (isDark ? DesignSystem.darkPrimary.withOpacity(0.08) : DesignSystem.lightAccent.withOpacity(0.05))
                      : (isDark ? DesignSystem.darkSurface : Colors.white),
                  borderRadius: BorderRadius.circular(DesignSystem.radiusL),
                  border: Border.all(
                    color: isSelected
                        ? (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent)
                        : (isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundImage: NetworkImage(item.store.logoUrl),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.store.name,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                              Row(
                                children: [
                                  Icon(Icons.star_rounded, color: DesignSystem.gold, size: 12),
                                  const SizedBox(width: 4),
                                  Text(
                                    AppLocalizations.of(context)!.ratingReviews(item.store.rating, item.store.reviewsCount),
                                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Text(
                          item.distance,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 14, color: Colors.grey),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            item.address,
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.access_time_rounded, size: 14, color: Colors.grey),
                        const SizedBox(width: 6),
                        Text(
                          AppLocalizations.of(context)!.openHours(item.hours),
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.phone_outlined, size: 14, color: Colors.grey),
                        const SizedBox(width: 6),
                        Text(
                          item.phone,
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                    if (isSelected) ...[
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => context.push('/store/${item.store.id}'),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 8),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: Text(AppLocalizations.of(context)!.viewStore, style: const TextStyle(fontSize: 12)),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => _getDirections(item),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 8),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              icon: const Icon(Icons.navigation_rounded, size: 14),
                              label: Text(AppLocalizations.of(context)!.directions, style: const TextStyle(fontSize: 12)),
                            ),
                          ),
                        ],
                      ),
                    ]
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

class UserLocationMarker extends StatefulWidget {
  const UserLocationMarker({super.key});

  @override
  State<UserLocationMarker> createState() => _UserLocationMarkerState();
}

class _UserLocationMarkerState extends State<UserLocationMarker> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 32 * _controller.value,
              height: 32 * _controller.value,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue.withOpacity(1.0 - _controller.value),
              ),
            ),
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: const [
                  BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2)),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class StorePinMarker extends StatelessWidget {
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;

  const StorePinMarker({
    super.key,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final pinColor = isSelected
        ? (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent)
        : Colors.redAccent;
    final pinSize = isSelected ? 42.0 : 34.0;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: pinSize,
        height: pinSize,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.location_on_rounded,
              color: pinColor,
              size: pinSize,
            ),
            Positioned(
              top: isSelected ? 8 : 6,
              child: const Icon(
                Icons.storefront_rounded,
                color: Colors.white,
                size: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MockMapPainter extends CustomPainter {
  final bool isDark;

  MockMapPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final paintRoad = Paint()
      ..color = isDark ? const Color(0xFF1E293B) : Colors.white
      ..strokeWidth = 24.0
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final paintPark = Paint()
      ..color = isDark ? const Color(0xFF064E3B) : Colors.green.shade50
      ..style = PaintingStyle.fill;

    final paintWater = Paint()
      ..color = isDark ? const Color(0xFF0F172A) : Colors.blue.shade50
      ..style = PaintingStyle.fill;

    // Draw parks
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(20, 20, 100, 80), const Radius.circular(8)),
      paintPark,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(250, 40, 120, 100), const Radius.circular(8)),
      paintPark,
    );

    // Draw water bodies
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(0, 320, 400, 80), const Radius.circular(0)),
      paintWater,
    );

    // Draw main roads (streets grid)
    // Horizontal 1
    canvas.drawLine(const Offset(-50, 120), const Offset(450, 120), paintRoad);
    // Horizontal 2
    canvas.drawLine(const Offset(-50, 220), const Offset(450, 220), paintRoad);
    // Vertical 1
    canvas.drawLine(const Offset(100, -50), const Offset(100, 350), paintRoad);
    // Vertical 2
    canvas.drawLine(const Offset(260, -50), const Offset(260, 350), paintRoad);

    // Add road markings (yellow center line)
    final paintMarking = Paint()
      ..color = isDark ? Colors.amber.withOpacity(0.3) : Colors.amber.withOpacity(0.6)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    canvas.drawLine(const Offset(-50, 120), const Offset(450, 120), paintMarking);
    canvas.drawLine(const Offset(-50, 220), const Offset(450, 220), paintMarking);
    canvas.drawLine(const Offset(100, -50), const Offset(100, 350), paintMarking);
    canvas.drawLine(const Offset(260, -50), const Offset(260, 350), paintMarking);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
