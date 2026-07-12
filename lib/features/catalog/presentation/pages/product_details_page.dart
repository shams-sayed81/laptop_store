import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/price_widget.dart';
import '../../../../core/widgets/rating_widget.dart';
import '../../../../core/widgets/laptop_card.dart';
import '../../../../core/mock/mock_database.dart';
import '../../domain/entities/review.dart';
import '../../../cart_wishlist/presentation/cubit/cart_cubit.dart';
import '../../../cart_wishlist/presentation/cubit/wishlist_cubit.dart';
import '../../../cart_wishlist/presentation/cubit/wishlist_state.dart';
import '../cubit/compare_cubit.dart';
import '../cubit/compare_state.dart';
import '../cubit/product_details_cubit.dart';
import '../cubit/product_details_state.dart';
import '../widgets/product_gallery_widget.dart';
import '../widgets/rich_description_renderer.dart';

class ProductDetailsPage extends StatefulWidget {
  final String laptopId;

  const ProductDetailsPage({super.key, required this.laptopId});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int _activeTabIndex = 0; // 0: Overview, 1: Specifications, 2: Reviews
  String _selectedSort = 'Recent'; // Recent, Highest, Lowest
  final Map<String, int> _helpfulClicks = {}; // Track clicked reviews and add +1 locally
  final Map<String, bool> _votedReviews = {}; // Track if a review has been voted

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void didUpdateWidget(ProductDetailsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.laptopId != widget.laptopId) {
      _loadData();
    }
  }

  void _loadData() {
    context.read<ProductDetailsCubit>().loadProductDetails(widget.laptopId);
    setState(() {
      _activeTabIndex = 0;
    });
  }

  void _openImageZoom(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.9),
      builder: (dialogCtx) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.close_rounded),
              onPressed: () => Navigator.of(dialogCtx).pop(),
            ),
          ),
          body: Center(
            child: InteractiveViewer(
              clipBehavior: Clip.none,
              minScale: 0.5,
              maxScale: 4.0,
              child: Image.network(
                imageUrl,
                fit: BoxFit.contain,
              ),
            ),
          ),
        );
      },
    );
  }

  void _showNotifyMeBottomSheet(BuildContext context, String laptopName) {
    final emailController = TextEditingController(text: MockDatabase.currentUser.email);
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (bottomSheetCtx) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(bottomSheetCtx).viewInsets.bottom,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF0F172A) : Colors.white,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            ),
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white.withOpacity(0.2) : Colors.grey.shade300,
                      borderRadius: const BorderRadius.all(Radius.circular(2)),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  AppLocalizations.of(context)!.notifyMeWhenAvailable,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  AppLocalizations.of(context)!.notifyMeDesc(laptopName),
                  style: TextStyle(
                    color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)!.email,
                    prefixIcon: const Icon(Icons.email_outlined),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(bottomSheetCtx).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(AppLocalizations.of(context)!.subscribedStockUpdates(emailController.text)),
                          backgroundColor: DesignSystem.success,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    child: Text(AppLocalizations.of(context)!.subscribe),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<Review> _getSortedReviews(List<Review> reviews) {
    final List<Review> sorted = List.from(reviews);
    if (_selectedSort == 'Highest') {
      sorted.sort((a, b) => b.rating.compareTo(a.rating));
    } else if (_selectedSort == 'Lowest') {
      sorted.sort((a, b) => a.rating.compareTo(b.rating));
    } else {
      // Recent (default)
      sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    }
    return sorted;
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
        actions: [
          BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
            builder: (context, state) {
              if (state is ProductDetailsLoaded) {
                return BlocBuilder<WishlistCubit, WishlistState>(
                  builder: (context, wishlistState) {
                    final isFav = context.read<WishlistCubit>().isFavorite(state.laptop.id);
                    return IconButton(
                      icon: Icon(
                        isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        color: isFav ? DesignSystem.error : null,
                      ),
                      onPressed: () => context.read<WishlistCubit>().toggleWishlist(state.laptop),
                    );
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
          BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
            builder: (context, state) {
              if (state is ProductDetailsLoaded) {
                return BlocBuilder<CompareCubit, CompareState>(
                  builder: (context, compareState) {
                    final isComp = context.read<CompareCubit>().isCompared(state.laptop.id);
                    return IconButton(
                      icon: Icon(
                        Icons.compare_arrows_rounded,
                        color: isComp ? (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent) : null,
                      ),
                      onPressed: () => context.read<CompareCubit>().toggleCompare(state.laptop),
                    );
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
        builder: (context, state) {
          if (state is ProductDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductDetailsLoaded) {
            final laptop = state.laptop;
            final reviews = MockDatabase.laptopReviews[laptop.id] ?? [];

            if (isDesktop) {
              return _buildDesktopLayout(context, laptop, reviews, isDark, theme);
            } else {
              return _buildMobileLayout(context, laptop, reviews, isDark, theme);
            }
          } else if (state is ProductDetailsError) {
            return Center(child: Text(AppLocalizations.of(context)!.errorMsg(state.message)));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildDesktopLayout(
    BuildContext context,
    dynamic laptop,
    List<Review> reviews,
    bool isDark,
    ThemeData theme,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column: Interactive Image Gallery
        Expanded(
          flex: 3,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                ProductGalleryWidget(
                  fallbackImages: laptop.images,
                  galleryImages: laptop.gallery,
                  laptopId: laptop.id,
                ),
              ],
            ),
          ),
        ),
        // Right Column: Info, tabs, spec, reviews & floating bottom bar simulation
        Expanded(
          flex: 4,
          child: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 120.0),
                children: [
                  _buildHeaderSection(laptop, isDark, theme),
                  const SizedBox(height: 16),
                  _buildStoreLink(laptop, isDark),
                  const SizedBox(height: 24),
                  _buildSegmentedTabs(theme, isDark),
                  const SizedBox(height: 20),
                  _buildActiveTabContent(laptop, reviews, isDark, theme),
                  const SizedBox(height: 32),
                  _buildRelatedProducts(context, laptop.id),
                ],
              ),
              Positioned(
                bottom: 16,
                left: 16,
                right: 16,
                child: _buildBuyActionBar(laptop, context),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(
    BuildContext context,
    dynamic laptop,
    List<Review> reviews,
    bool isDark,
    ThemeData theme,
  ) {
    return Stack(
      children: [
        ListView(
          padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 120.0),
          children: [
            ProductGalleryWidget(
              fallbackImages: laptop.images,
              galleryImages: laptop.gallery,
              laptopId: laptop.id,
            ),
            const SizedBox(height: 24),
            _buildHeaderSection(laptop, isDark, theme),
            const SizedBox(height: 16),
            _buildStoreLink(laptop, isDark),
            const SizedBox(height: 24),
            _buildSegmentedTabs(theme, isDark),
            const SizedBox(height: 20),
            _buildActiveTabContent(laptop, reviews, isDark, theme),
            const SizedBox(height: 32),
            _buildRelatedProducts(context, laptop.id),
          ],
        ),
        Positioned(
          bottom: 16,
          left: 16,
          right: 16,
          child: _buildBuyActionBar(laptop, context),
        ),
      ],
    );
  }

  // --- Layout Helper Widgets ---

  Widget _buildHeaderSection(dynamic laptop, bool isDark, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                laptop.brand,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                laptop.name,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            PriceWidget(price: laptop.price, oldPrice: laptop.oldPrice, fontSize: 20),
            const SizedBox(height: 6),
            RatingWidget(rating: laptop.rating, count: laptop.reviewsCount, size: 13),
          ],
        ),
      ],
    );
  }

  Widget _buildStoreLink(dynamic laptop, bool isDark) {
    return GestureDetector(
      onTap: () => context.push('/store/${laptop.storeId}'),
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        borderRadius: DesignSystem.borderL,
        child: Row(
          children: [
            const Icon(Icons.storefront_rounded),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    laptop.storeName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    AppLocalizations.of(context)!.certifiedPartnerSeller,
                    style: TextStyle(
                      color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 14),
          ],
        ),
      ),
    );
  }

  Widget _buildSegmentedTabs(ThemeData theme, bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildTabHeaderItem(AppLocalizations.of(context)!.overview, 0, isDark),
        _buildTabHeaderItem(AppLocalizations.of(context)!.specs, 1, isDark),
        _buildTabHeaderItem(AppLocalizations.of(context)!.reviews, 2, isDark),
      ],
    );
  }

  Widget _buildTabHeaderItem(String label, int index, bool isDark) {
    final isSelected = _activeTabIndex == index;
    final activeColor = isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent;
    return GestureDetector(
      onTap: () {
        setState(() {
          _activeTabIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? activeColor : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? activeColor : (isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary),
          ),
        ),
      ),
    );
  }

  Widget _buildActiveTabContent(dynamic laptop, List<Review> reviews, bool isDark, ThemeData theme) {
    switch (_activeTabIndex) {
      case 0:
        return _buildOverviewContent(laptop, isDark, theme);
      case 1:
        return _buildSpecsTable(context, laptop.specs);
      case 2:
        return _buildReviewsContent(laptop, reviews, isDark, theme);
      default:
        return const SizedBox.shrink();
    }
  }

  // --- Overview Tab Content ---
  String _getLocalizedSpecKey(BuildContext context, String key) {
    switch (key) {
      case 'Processor': return AppLocalizations.of(context)!.specProcessor;
      case 'Memory': return AppLocalizations.of(context)!.specMemory;
      case 'Storage': return AppLocalizations.of(context)!.specStorage;
      case 'Graphics': return AppLocalizations.of(context)!.specGraphics;
      case 'Display': return AppLocalizations.of(context)!.specDisplay;
      case 'Weight': return AppLocalizations.of(context)!.specWeight;
      case 'OS': return AppLocalizations.of(context)!.specOS;
      case 'Warranty': return AppLocalizations.of(context)!.specWarranty;
      default: return key;
    }
  }

  Widget _buildOverviewContent(dynamic laptop, bool isDark, ThemeData theme) {
    if (laptop.richDescription != null && laptop.richDescription!.isNotEmpty) {
      return RichDescriptionRenderer(
        blocks: laptop.richDescription!,
        laptopId: laptop.id,
      );
    }

    // Generate dynamic key features
    final processorVal = laptop.specs['Processor'] ?? AppLocalizations.of(context)!.processorFallback;
    final displayVal = laptop.specs['Display'] ?? AppLocalizations.of(context)!.screenResolutionFallback;
    final storageVal = laptop.specs['Storage'] ?? AppLocalizations.of(context)!.ssdFallback;
    final memoryVal = laptop.specs['Memory'] ?? AppLocalizations.of(context)!.memoryFallback;
    final weightVal = laptop.specs['Weight'] ?? AppLocalizations.of(context)!.weightFallback;

    final features = [
      AppLocalizations.of(context)!.featurePerformance(processorVal),
      AppLocalizations.of(context)!.featureDisplay(displayVal),
      AppLocalizations.of(context)!.featureSpeed(storageVal, memoryVal),
      AppLocalizations.of(context)!.featureWeight(weightVal),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          laptop.description,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          AppLocalizations.of(context)!.keyFeatures,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...features.map((f) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                f,
                style: TextStyle(
                  fontSize: 13,
                  color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                  height: 1.4,
                ),
              ),
            )),
      ],
    );
  }

  // --- Specs Tab Content ---
  Widget _buildSpecsTable(BuildContext context, Map<String, String> specs) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? DesignSystem.darkSurface : Colors.white,
        borderRadius: DesignSystem.borderL,
        border: Border.all(
          color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
        ),
      ),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(1.2),
          1: FlexColumnWidth(2.0),
        },
        children: specs.entries.map((entry) {
          return TableRow(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isDark ? DesignSystem.darkBorder.withOpacity(0.5) : DesignSystem.lightBorder.withOpacity(0.5),
                  width: 0.5,
                ),
              ),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
                child: Text(
                  _getLocalizedSpecKey(context, entry.key),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
                child: Text(
                  entry.value,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
                  ),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  // --- Reviews Tab Content ---
  Widget _buildReviewsContent(dynamic laptop, List<Review> reviews, bool isDark, ThemeData theme) {
    if (reviews.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Icon(Icons.rate_review_outlined, size: 48, color: Colors.grey),
              const SizedBox(height: 12),
              Text(
                AppLocalizations.of(context)!.noWrittenReviewsYet,
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                AppLocalizations.of(context)!.beFirstToReview,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
      );
    }

    final double averageReviewScore = reviews.map((r) => r.rating).reduce((a, b) => a + b) / reviews.length;
    final sortedReviews = _getSortedReviews(reviews);

    // Distribution
    final Map<int, int> ratingCounts = {5: 0, 4: 0, 3: 0, 2: 0, 1: 0};
    for (var r in reviews) {
      int roundedValue = r.rating.round();
      if (ratingCounts.containsKey(roundedValue)) {
        ratingCounts[roundedValue] = ratingCounts[roundedValue]! + 1;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Summary Card
        Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: isDark ? DesignSystem.darkSurface : Colors.white,
            borderRadius: DesignSystem.borderL,
            border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
          ),
          child: Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    averageReviewScore.toStringAsFixed(1),
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: List.generate(5, (index) {
                      return Icon(
                        index < averageReviewScore.round() ? Icons.star_rounded : Icons.star_border_rounded,
                        color: DesignSystem.gold,
                        size: 16,
                      );
                    }),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    AppLocalizations.of(context)!.writtenReviewsCount(reviews.length),
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  children: [5, 4, 3, 2, 1].map((stars) {
                    final count = ratingCounts[stars] ?? 0;
                    final double percentage = reviews.isNotEmpty ? (count / reviews.length) : 0.0;
                    return Row(
                      children: [
                        Text('$stars ⭐', style: const TextStyle(fontSize: 11)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: percentage,
                              backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.shade200,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                              ),
                              minHeight: 6,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text('$count', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Review Header: Filter & Sort dropdown
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppLocalizations.of(context)!.userReviews,
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            DropdownButton<String>(
              value: _selectedSort,
              underline: const SizedBox(),
              icon: const Icon(Icons.tune_rounded, size: 16),
              style: TextStyle(
                fontSize: 12,
                color: isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary,
                fontWeight: FontWeight.bold,
              ),
              dropdownColor: isDark ? DesignSystem.darkSurface : Colors.white,
              items: ['Recent', 'Highest', 'Lowest'].map((s) {
                String label = '';
                if (s == 'Recent') {
                  label = AppLocalizations.of(context)!.recentFirst;
                } else if (s == 'Highest') {
                  label = AppLocalizations.of(context)!.highestFirst;
                } else if (s == 'Lowest') {
                  label = AppLocalizations.of(context)!.lowestFirst;
                }
                return DropdownMenuItem<String>(
                  value: s,
                  child: Text(label),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    _selectedSort = val;
                  });
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 12),

        // List of Reviews
        ...sortedReviews.map((r) => _buildReviewCard(r, isDark)),
      ],
    );
  }

  Widget _buildReviewCard(Review review, bool isDark) {
    final formattedDate = DateFormat('MMM dd, yyyy').format(review.createdAt);
    final localHelpfulCount = (review.helpfulCount) + (_helpfulClicks[review.id] ?? 0);
    final hasVoted = _votedReviews[review.id] ?? false;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: isDark ? DesignSystem.darkSurface : Colors.white,
        borderRadius: DesignSystem.borderL,
        border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(review.userAvatarUrl),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.userName,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    Row(
                      children: [
                        Row(
                          children: List.generate(5, (index) {
                            return Icon(
                              index < review.rating.round() ? Icons.star_rounded : Icons.star_border_rounded,
                              color: DesignSystem.gold,
                              size: 12,
                            );
                          }),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          formattedDate,
                          style: const TextStyle(color: Colors.grey, fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (review.isVerified)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: DesignSystem.success.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.verified_rounded, color: DesignSystem.success, size: 10),
                      const SizedBox(width: 4),
                      Text(AppLocalizations.of(context)!.verifiedPurchase, style: const TextStyle(color: DesignSystem.success, fontSize: 8, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            review.content,
            style: const TextStyle(fontSize: 13, height: 1.4),
          ),
          if (review.imageUrls.isNotEmpty) ...[
            const SizedBox(height: 12),
            Row(
              children: review.imageUrls.map((img) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: GestureDetector(
                    onTap: () => _openImageZoom(context, img),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(DesignSystem.radiusS),
                      child: Image.network(
                        img,
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                onPressed: hasVoted
                    ? null
                    : () {
                        setState(() {
                          _helpfulClicks[review.id] = 1;
                          _votedReviews[review.id] = true;
                        });
                      },
                icon: Icon(
                  Icons.thumb_up_alt_outlined,
                  size: 13,
                  color: hasVoted ? DesignSystem.success : Colors.grey,
                ),
                label: Text(
                  AppLocalizations.of(context)!.helpfulWithCount(localHelpfulCount),
                  style: TextStyle(
                    fontSize: 11,
                    color: hasVoted ? DesignSystem.success : Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- Related Laptops List ---
  Widget _buildRelatedProducts(BuildContext context, String currentLaptopId) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final allLaptops = MockDatabase.laptops;
    final related = allLaptops.where((l) => l.id != currentLaptopId).take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.relatedLaptops,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 250,
          child: BlocBuilder<WishlistCubit, WishlistState>(
            builder: (context, wishlistState) {
              return BlocBuilder<CompareCubit, CompareState>(
                builder: (context, compareState) {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: related.length,
                    itemBuilder: (context, index) {
                      final item = related[index];
                      final isFav = context.read<WishlistCubit>().isFavorite(item.id);
                      final isComp = context.read<CompareCubit>().isCompared(item.id);

                      return Container(
                        width: 180,
                        margin: const EdgeInsets.only(right: 16),
                        child: LaptopCard(
                          laptop: item,
                          isFavorite: isFav,
                          onFavoriteTap: () => context.read<WishlistCubit>().toggleWishlist(item),
                          isCompared: isComp,
                          onCompareTap: () => context.read<CompareCubit>().toggleCompare(item),
                          onTap: () => context.push('/product/${item.id}'),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  // --- Bottom Buy/Notify Pinned Bar ---
  Widget _buildBuyActionBar(dynamic laptop, BuildContext context) {
    if (!laptop.isAvailable || laptop.stockCount == 0) {
      return GlassCard(
        blur: 24,
        opacity: 0.35,
        borderRadius: DesignSystem.borderXL,
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton.icon(
            onPressed: () => _showNotifyMeBottomSheet(context, laptop.name),
            style: ElevatedButton.styleFrom(
              backgroundColor: DesignSystem.error,
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.notifications_active_outlined),
            label: Text(AppLocalizations.of(context)!.notifyMeWhenAvailable, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      );
    }

    return GlassCard(
      blur: 24,
      opacity: 0.35,
      borderRadius: DesignSystem.borderXL,
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          // Add to Cart
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                context.read<CartCubit>().addToCart(laptop);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context)!.addedToCart),
                    duration: const Duration(seconds: 1),
                    backgroundColor: DesignSystem.success,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Text(AppLocalizations.of(context)!.addToCart),
            ),
          ),
          const SizedBox(width: 12),
          // Buy Now
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                context.read<CartCubit>().addToCart(laptop);
                context.go('/cart');
              },
              child: Text(AppLocalizations.of(context)!.buyNow),
            ),
          ),
        ],
      ),
    );
  }
}
