import 'package:flutter/material.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/description_block.dart';

class ProductGalleryWidget extends StatefulWidget {
  final List<String> fallbackImages;
  final List<GalleryImage>? galleryImages;
  final String laptopId;

  const ProductGalleryWidget({
    super.key,
    required this.fallbackImages,
    this.galleryImages,
    required this.laptopId,
  });

  @override
  State<ProductGalleryWidget> createState() => _ProductGalleryWidgetState();
}

class _ProductGalleryWidgetState extends State<ProductGalleryWidget> {
  String _activeCategory = 'All'; // 'All', 'Product', 'Lifestyle', 'Promo'
  int _activeImageIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<GalleryImage> get _allImages {
    if (widget.galleryImages != null && widget.galleryImages!.isNotEmpty) {
      return widget.galleryImages!;
    }
    return widget.fallbackImages
        .map((img) => GalleryImage(url: img, type: 'product'))
        .toList();
  }

  List<GalleryImage> get _filteredImages {
    final all = _allImages;
    if (_activeCategory == 'All') return all;
    return all.where((img) => img.type.toLowerCase() == _activeCategory.toLowerCase()).toList();
  }

  void _changeCategory(String category) {
    setState(() {
      _activeCategory = category;
      _activeImageIndex = 0;
    });
    if (_pageController.hasClients) {
      _pageController.jumpToPage(0);
    }
  }

  void _openImageZoom(BuildContext context, int initialIndex, List<GalleryImage> images) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.95),
      builder: (dialogCtx) {
        return _FullScreenGalleryDialog(
          images: images,
          initialIndex: initialIndex,
          laptopId: widget.laptopId,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final images = _filteredImages;
    
    // Check which categories are actually available in the gallery data
    final all = _allImages;
    final hasLifestyle = all.any((img) => img.type == 'lifestyle');
    final hasPromo = all.any((img) => img.type == 'promo');
    
    final categories = ['All', 'Product'];
    if (hasLifestyle) categories.add('Lifestyle');
    if (hasPromo) categories.add('Promo');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Category Filters
        if (categories.length > 2)
          Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: categories.map((cat) {
                  final isSelected = _activeCategory == cat;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: isSelected,
                      onSelected: (_) => _changeCategory(cat),
                      selectedColor: isDark 
                          ? DesignSystem.darkPrimary.withOpacity(0.25)
                          : DesignSystem.lightAccent.withOpacity(0.15),
                      labelStyle: TextStyle(
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected
                            ? (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent)
                            : (isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(DesignSystem.radiusM),
                        side: BorderSide(
                          color: isSelected
                              ? (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent)
                              : Colors.transparent,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

        // Carousel Slider
        GlowContainer(
          blurRadius: 20,
          glowColor: isDark 
              ? DesignSystem.darkPrimary.withOpacity(0.06) 
              : Colors.black.withOpacity(0.03),
          height: 320,
          borderRadius: DesignSystem.borderXXL,
          child: ClipRRect(
            borderRadius: DesignSystem.borderXXL,
            child: Stack(
              children: [
                if (images.isNotEmpty)
                  PageView.builder(
                    controller: _pageController,
                    itemCount: images.length,
                    onPageChanged: (idx) {
                      setState(() {
                        _activeImageIndex = idx;
                      });
                    },
                    itemBuilder: (context, idx) {
                      return MouseRegion(
                        cursor: SystemMouseCursors.zoomIn,
                        child: GestureDetector(
                          onTap: () => _openImageZoom(context, idx, images),
                          child: Hero(
                            tag: 'gallery_hero_${widget.laptopId}_${images[idx].url}_$idx',
                            child: Image.network(
                              images[idx].url,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              errorBuilder: (context, error, stackTrace) => Container(
                                color: isDark ? DesignSystem.darkSurface : Colors.grey.shade100,
                                child: const Center(
                                  child: Icon(Icons.broken_image_rounded, size: 48, color: Colors.grey),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  )
                else
                  Container(
                    color: isDark ? DesignSystem.darkSurface : Colors.grey.shade100,
                    child: Center(
                      child: Text(AppLocalizations.of(context)!.noImagesInCategory),
                    ),
                  ),
                
                // Indicators & Category Info Badge
                if (images.isNotEmpty) ...[
                  Positioned(
                    top: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        images[_activeImageIndex].type.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(images.length, (idx) {
                        final isSelected = _activeImageIndex == idx;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 240),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: isSelected ? 20 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent)
                                : Colors.white.withOpacity(0.4),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),
                  )
                ]
              ],
            ),
          ),
        ),
        
        const SizedBox(height: 12),

        // Thumbnail Strip
        if (images.length > 1)
          Center(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(images.length, (idx) {
                  final isSelected = _activeImageIndex == idx;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _activeImageIndex = idx;
                        });
                        _pageController.animateToPage(
                          idx,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(DesignSystem.radiusM),
                          border: Border.all(
                            color: isSelected
                                ? (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent)
                                : Colors.transparent,
                            width: 2.5,
                          ),
                          boxShadow: isSelected
                              ? (isDark ? DesignSystem.darkGlowCyan : DesignSystem.lightCardShadow)
                              : null,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(DesignSystem.radiusM - 2),
                          child: Image.network(
                            images[idx].url,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
      ],
    );
  }
}

class _FullScreenGalleryDialog extends StatefulWidget {
  final List<GalleryImage> images;
  final int initialIndex;
  final String laptopId;

  const _FullScreenGalleryDialog({
    required this.images,
    required this.initialIndex,
    required this.laptopId,
  });

  @override
  State<_FullScreenGalleryDialog> createState() => _FullScreenGalleryDialogState();
}

class _FullScreenGalleryDialogState extends State<_FullScreenGalleryDialog> {
  late int _currentIndex;
  late PageController _dialogPageController;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _dialogPageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _dialogPageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Image ${_currentIndex + 1} of ${widget.images.length} (${widget.images[_currentIndex].type})',
          style: const TextStyle(fontSize: 14, color: Colors.white70),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          // Pinch Zoom Swiper
          PageView.builder(
            controller: _dialogPageController,
            itemCount: widget.images.length,
            onPageChanged: (idx) {
              setState(() {
                _currentIndex = idx;
              });
            },
            itemBuilder: (context, idx) {
              return InteractiveViewer(
                clipBehavior: Clip.none,
                minScale: 0.5,
                maxScale: 4.0,
                child: Center(
                  child: Hero(
                    tag: 'gallery_hero_${widget.laptopId}_${widget.images[idx].url}_$idx',
                    child: Image.network(
                      widget.images[idx].url,
                      fit: BoxFit.contain,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                ),
              );
            },
          ),
          
          // Left Navigation Arrow for Web/Desktop
          if (_currentIndex > 0)
            Positioned(
              left: 16,
              child: CircleAvatar(
                backgroundColor: Colors.black.withOpacity(0.5),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
                  onPressed: () {
                    _dialogPageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                ),
              ),
            ),

          // Right Navigation Arrow for Web/Desktop
          if (_currentIndex < widget.images.length - 1)
            Positioned(
              right: 16,
              child: CircleAvatar(
                backgroundColor: Colors.black.withOpacity(0.5),
                child: IconButton(
                  icon: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 18),
                  onPressed: () {
                    _dialogPageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                ),
              ),
            ),

          // Lower Page Indicators
          Positioned(
            bottom: 32,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: List.generate(widget.images.length, (idx) {
                  final isSelected = _currentIndex == idx;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: isSelected ? 12 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: isSelected ? DesignSystem.darkPrimary : Colors.white24,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
