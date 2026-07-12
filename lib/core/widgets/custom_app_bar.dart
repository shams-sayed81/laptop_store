import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'glass_card.dart';
import '../theme/design_system.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final String? titleText;
  final Widget? leading;
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  const CustomAppBar({
    super.key,
    this.title,
    this.titleText,
    this.leading,
    this.actions,
    this.showBackButton = true,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget? leadingWidget = leading;
    if (leadingWidget == null && showBackButton) {
      leadingWidget = Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            color: theme.brightness == Brightness.dark 
                ? Colors.white.withOpacity(0.05) 
                : Colors.black.withOpacity(0.03),
            borderRadius: BorderRadius.circular(DesignSystem.radiusS),
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 16),
            onPressed: onBackPressed ?? () {
              if (Navigator.of(context).canPop()) {
                Navigator.of(context).pop();
              } else {
                context.go('/');
              }
            },
          ),
        ),
      );
    }

    return GlassCard(
      blur: 16.0,
      opacity: 0.3,
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(DesignSystem.radiusXL),
        bottomRight: Radius.circular(DesignSystem.radiusXL),
      ),
      border: Border(
        bottom: BorderSide(
          color: theme.brightness == Brightness.dark
              ? Colors.white.withOpacity(0.05)
              : Colors.black.withOpacity(0.05),
          width: 1,
        ),
      ),
      child: SafeArea(
        child: Container(
          height: preferredSize.height,
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: NavigationToolbar(
            leading: leadingWidget,
            middle: title ?? (titleText != null
                ? Text(
                    titleText!,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  )
                : null),
            trailing: actions != null
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: actions!,
                  )
                : null,
            centerMiddle: true,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60.0);
}
