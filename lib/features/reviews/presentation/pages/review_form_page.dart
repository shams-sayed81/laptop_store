import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/di/injection.dart';
import '../../domain/entities/user_review.dart';
import '../cubit/review_form_cubit.dart';
import '../cubit/review_form_state.dart';
import '../widgets/review_success_dialog.dart';

/// Full-screen review form page.
/// Route: /review/:laptopId?orderId=&itemId=&laptopName=&imageUrl=
/// Can also be used for edit mode by passing [existingReview].
class ReviewFormPage extends StatelessWidget {
  final String laptopId;
  final String orderId;
  final String itemId;
  final String laptopName;
  final String laptopImageUrl;
  final UserReview? existingReview;

  const ReviewFormPage({
    super.key,
    required this.laptopId,
    required this.orderId,
    required this.itemId,
    required this.laptopName,
    required this.laptopImageUrl,
    this.existingReview,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = getIt<ReviewFormCubit>();
        if (existingReview != null) cubit.loadForEdit(existingReview!);
        return cubit;
      },
      child: _ReviewFormView(
        laptopId: laptopId,
        orderId: orderId,
        itemId: itemId,
        laptopName: laptopName,
        laptopImageUrl: laptopImageUrl,
        existingReview: existingReview,
      ),
    );
  }
}

class _ReviewFormView extends StatefulWidget {
  final String laptopId;
  final String orderId;
  final String itemId;
  final String laptopName;
  final String laptopImageUrl;
  final UserReview? existingReview;

  const _ReviewFormView({
    required this.laptopId,
    required this.orderId,
    required this.itemId,
    required this.laptopName,
    required this.laptopImageUrl,
    this.existingReview,
  });

  @override
  State<_ReviewFormView> createState() => _ReviewFormViewState();
}

class _ReviewFormViewState extends State<_ReviewFormView> {
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;
  static const int _maxContentLength = 500;

  bool get _isEditMode => widget.existingReview != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.existingReview?.title ?? '');
    _contentController = TextEditingController(text: widget.existingReview?.content ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocListener<ReviewFormCubit, ReviewFormState>(
      listener: (context, state) {
        if (state is ReviewFormSuccess) {
          _showSuccessDialog(context, state.pointsAwarded);
        } else if (state is ReviewFormEditSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context)!.reviewUpdatedSuccessfully),
              backgroundColor: DesignSystem.success,
              behavior: SnackBarBehavior.floating,
            ),
          );
          Future.delayed(const Duration(milliseconds: 600), () {
            if (context.mounted) context.pop();
          });
        } else if (state is ReviewFormError) {
          final String errorMsg;
          if (state.validationError == ReviewFormValidationError.noRating) {
            errorMsg = AppLocalizations.of(context)!.selectStarRating;
          } else if (state.validationError == ReviewFormValidationError.noContent) {
            errorMsg = AppLocalizations.of(context)!.reviewDescriptionRequired;
          } else {
            errorMsg = state.message;
          }
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(errorMsg),
              backgroundColor: DesignSystem.error,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      child: CustomScaffold(
        safeAreaTop: true,
        appBar: CustomAppBar(
          titleText: _isEditMode
              ? AppLocalizations.of(context)!.editYourReview
              : AppLocalizations.of(context)!.writeAReview,
          showBackButton: true,
        ),
        body: BlocBuilder<ReviewFormCubit, ReviewFormState>(
          builder: (context, state) {
            final isSubmitting = state is ReviewFormSubmitting;
            return ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                // Product header card
                _buildProductCard(isDark, theme),
                const SizedBox(height: 24),

                // Star rating
                _buildSection(
                  AppLocalizations.of(context)!.yourRating,
                  Icons.star_rounded,
                  isDark,
                  theme,
                  _buildStarRating(context, state, isDark),
                ),
                const SizedBox(height: 20),

                // Review title (optional)
                _buildSection(
                  AppLocalizations.of(context)!.reviewTitleOptional,
                  Icons.title_rounded,
                  isDark,
                  theme,
                  TextField(
                    controller: _titleController,
                    onChanged: (v) => context.read<ReviewFormCubit>().setTitle(v),
                    maxLength: 80,
                    decoration: InputDecoration(
                      hintText: AppLocalizations.of(context)!.summarizeYourExperience,
                      counterText: '',
                      filled: true,
                      fillColor: isDark ? DesignSystem.darkSurface : Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: DesignSystem.borderM,
                        borderSide: BorderSide(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: DesignSystem.borderM,
                        borderSide: BorderSide(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: DesignSystem.borderM,
                        borderSide: BorderSide(
                          color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Description (required)
                _buildSection(
                  AppLocalizations.of(context)!.yourReview,
                  Icons.chat_bubble_outline_rounded,
                  isDark,
                  theme,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: _contentController,
                        onChanged: (v) => context.read<ReviewFormCubit>().setContent(v),
                        maxLines: 5,
                        maxLength: _maxContentLength,
                        buildCounter: (context, {required currentLength, required isFocused, maxLength}) {
                          return Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              '$currentLength / $maxLength',
                              style: TextStyle(
                                fontSize: 11,
                                color: currentLength > (maxLength ?? 0) * 0.9
                                    ? DesignSystem.warning
                                    : (isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted),
                              ),
                            ),
                          );
                        },
                        decoration: InputDecoration(
                          hintText: AppLocalizations.of(context)!.reviewPlaceholder,
                          filled: true,
                          fillColor: isDark ? DesignSystem.darkSurface : Colors.grey.shade50,
                          border: OutlineInputBorder(
                            borderRadius: DesignSystem.borderM,
                            borderSide: BorderSide(
                              color: state is ReviewFormError && state.validationError == ReviewFormValidationError.noContent
                                  ? DesignSystem.error
                                  : (isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: DesignSystem.borderM,
                            borderSide: BorderSide(
                              color: state is ReviewFormError && state.validationError == ReviewFormValidationError.noContent
                                  ? DesignSystem.error
                                  : (isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: DesignSystem.borderM,
                            borderSide: BorderSide(
                              color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                      if (state is ReviewFormError && state.validationError == ReviewFormValidationError.noContent) ...[
                        const SizedBox(height: 4),
                        Text(
                          AppLocalizations.of(context)!.reviewDescriptionRequired,
                          style: const TextStyle(color: DesignSystem.error, fontSize: 12),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Photo upload
                _buildSection(
                  AppLocalizations.of(context)!.addPhotosOptional,
                  Icons.camera_alt_outlined,
                  isDark,
                  theme,
                  _buildImagePicker(context, state, isDark),
                ),
                const SizedBox(height: 20),

                // Anonymous toggle
                _buildSection(
                  AppLocalizations.of(context)!.reviewOptions,
                  Icons.tune_rounded,
                  isDark,
                  theme,
                  Container(
                    decoration: BoxDecoration(
                      color: isDark ? DesignSystem.darkSurface : Colors.white,
                      borderRadius: DesignSystem.borderM,
                      border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
                    ),
                    child: SwitchListTile(
                      value: state.isAnonymous,
                      onChanged: (_) => context.read<ReviewFormCubit>().toggleAnonymous(),
                      title: Text(AppLocalizations.of(context)!.postAnonymously, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                      subtitle: Text(
                        AppLocalizations.of(context)!.postAnonymouslySubtitle,
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                        ),
                      ),
                      activeColor: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Submit button
                if (!_isEditMode)
                  _buildSubmitButton(context, state, isSubmitting, isDark)
                else
                  _buildEditButton(context, state, isSubmitting, isDark),

                const SizedBox(height: 16),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildProductCard(bool isDark, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? DesignSystem.darkSurface : Colors.white,
        borderRadius: DesignSystem.borderL,
        border: Border.all(color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              widget.laptopImageUrl,
              width: 64,
              height: 64,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 64,
                height: 64,
                color: isDark ? DesignSystem.darkSurface : Colors.grey.shade100,
                child: const Icon(Icons.laptop_mac_rounded),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.reviewing,
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.laptopName,
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (!_isEditMode) ...[
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF3CD),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: DesignSystem.warning, width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.bolt_rounded, size: 12, color: DesignSystem.warning),
                        const SizedBox(width: 4),
                        Text(
                          AppLocalizations.of(context)!.loyaltyPointsEarned(50),
                          style: const TextStyle(fontSize: 10, color: DesignSystem.warning, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, IconData icon, bool isDark, ThemeData theme, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent),
            const SizedBox(width: 6),
            Text(
              title,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }

  Widget _buildStarRating(BuildContext context, ReviewFormState state, bool isDark) {
    final hasError = state is ReviewFormError && state.validationError == ReviewFormValidationError.noRating;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(5, (index) {
            final starIndex = index + 1;
            final filled = starIndex <= state.rating;
            return GestureDetector(
              onTap: () => context.read<ReviewFormCubit>().setRating(starIndex.toDouble()),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                margin: const EdgeInsets.only(right: 8),
                child: AnimatedScale(
                  scale: filled ? 1.15 : 1.0,
                  duration: const Duration(milliseconds: 150),
                  child: Icon(
                    filled ? Icons.star_rounded : Icons.star_border_rounded,
                    color: filled ? const Color(0xFFFFD700) : (isDark ? DesignSystem.darkBorder : Colors.grey.shade300),
                    size: 40,
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 6),
        Text(
          state.rating == 0
              ? AppLocalizations.of(context)!.tapStarToRate
              : _ratingLabel(state.rating.toInt(), context),
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: hasError
                ? DesignSystem.error
                : (isDark ? DesignSystem.darkTextSecondary : DesignSystem.lightTextSecondary),
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 4),
          Text(
            AppLocalizations.of(context)!.starRatingRequired,
            style: const TextStyle(color: DesignSystem.error, fontSize: 12),
          ),
        ],
      ],
    );
  }

  String _ratingLabel(int rating, BuildContext context) {
    switch (rating) {
      case 1: return AppLocalizations.of(context)!.ratingLabel1;
      case 2: return AppLocalizations.of(context)!.ratingLabel2;
      case 3: return AppLocalizations.of(context)!.ratingLabel3;
      case 4: return AppLocalizations.of(context)!.ratingLabel4;
      case 5: return AppLocalizations.of(context)!.ratingLabel5;
      default: return '';
    }
  }

  Widget _buildImagePicker(BuildContext context, ReviewFormState state, bool isDark) {
    final demoImages = [
      'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=200',
      'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=200',
      'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=200',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 90,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              // Add photo button
              GestureDetector(
                onTap: () {
                  // Simulate picking a random demo image
                  if (state.imageUrls.length < 5) {
                    final demo = demoImages[state.imageUrls.length % demoImages.length];
                    context.read<ReviewFormCubit>().addImage(demo);
                  }
                },
                child: Container(
                  width: 80,
                  height: 80,
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: isDark ? DesignSystem.darkSurface : Colors.grey.shade50,
                    borderRadius: DesignSystem.borderM,
                    border: Border.all(
                      color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_photo_alternate_outlined,
                        color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                        size: 28,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppLocalizations.of(context)!.addPhoto,
                        style: TextStyle(
                          fontSize: 9,
                          color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Uploaded images
              ...List.generate(state.imageUrls.length, (index) {
                return Stack(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        borderRadius: DesignSystem.borderM,
                        image: DecorationImage(
                          image: NetworkImage(state.imageUrls[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 2,
                      right: 10,
                      child: GestureDetector(
                        onTap: () => context.read<ReviewFormCubit>().removeImage(index),
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: const BoxDecoration(
                            color: DesignSystem.error,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.close, size: 12, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          AppLocalizations.of(context)!.photosAddedCount(state.imageUrls.length),
          style: TextStyle(
            fontSize: 11,
            color: isDark ? DesignSystem.darkTextMuted : DesignSystem.lightTextMuted,
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton(BuildContext context, ReviewFormState state, bool isSubmitting, bool isDark) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: isSubmitting
            ? null
            : () {
                FocusScope.of(context).unfocus();
                context.read<ReviewFormCubit>().submit(
                      orderId: widget.orderId,
                      itemId: widget.itemId,
                      laptopId: widget.laptopId,
                      laptopName: widget.laptopName,
                      laptopImageUrl: widget.laptopImageUrl,
                    );
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
          foregroundColor: isDark ? Colors.black : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: DesignSystem.borderL),
          elevation: 0,
        ),
        child: isSubmitting
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.star_rounded, size: 20),
                  const SizedBox(width: 8),
                  Text(AppLocalizations.of(context)!.submitReview, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
      ),
    );
  }

  Widget _buildEditButton(BuildContext context, ReviewFormState state, bool isSubmitting, bool isDark) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: isSubmitting
            ? null
            : () {
                FocusScope.of(context).unfocus();
                context.read<ReviewFormCubit>().submitEdit(widget.existingReview!.id);
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
          foregroundColor: isDark ? Colors.black : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: DesignSystem.borderL),
          elevation: 0,
        ),
        child: isSubmitting
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.edit_rounded, size: 20),
                  const SizedBox(width: 8),
                  Text(AppLocalizations.of(context)!.updateReview, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
      ),
    );
  }

  void _showSuccessDialog(BuildContext context, int pointsAwarded) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => ReviewSuccessDialog(pointsAwarded: pointsAwarded),
    ).then((_) {
      if (context.mounted) context.pop();
    });
  }
}
