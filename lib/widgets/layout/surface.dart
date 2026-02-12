import 'package:flutter/material.dart';
import 'package:ui_kit/foundations_theme/extensions.dart';
import 'package:ui_kit/foundations_theme/whisker_spacing.dart';

enum WhiskerSurfaceVariant {
  // On surface
  card,

  /// On card, but can fit more widgets
  highSurface,

  /// On card, only for input widgets
  form,
}

enum WhiskerSurfacePadding {
  /// Tight vertical, wide horizontal (e.g. toolbar-like)
  compactVertical,

  /// Wide vertical, tight horizontal (e.g. tall content blocks)
  compactHorizontal,

  /// Even compact padding (8px all sides)
  compact,

  /// Even comfortable padding (16px all sides)
  /// Note: This will be the most commonly used preset
  comfortable,
}

/// A configurable surface container used for Whisker UI elements.
///
/// Provides consistent elevation, color, border radius, and padding
/// across different surface types such as cards, high surfaces, and forms.
class WhiskerSurface extends StatelessWidget {
  factory WhiskerSurface.form({
    required Widget child,
    Key? key,
    WhiskerSurfacePadding padding = WhiskerSurfacePadding.comfortable,
    VoidCallback? onTap,
  }) => WhiskerSurface._(
    key: key,
    variant: WhiskerSurfaceVariant.form,
    padding: padding,
    onTap: onTap,
    child: child,
  );

  factory WhiskerSurface.high({
    required Widget child,
    Key? key,
    WhiskerSurfacePadding padding = WhiskerSurfacePadding.comfortable,
    VoidCallback? onTap,
  }) => WhiskerSurface._(
    key: key,
    variant: WhiskerSurfaceVariant.highSurface,
    padding: padding,
    onTap: onTap,
    child: child,
  );

  factory WhiskerSurface.card({
    required Widget child,
    Key? key,
    WhiskerSurfacePadding padding = WhiskerSurfacePadding.comfortable,
    VoidCallback? onTap,
  }) => WhiskerSurface._(
    key: key,
    variant: WhiskerSurfaceVariant.card,
    padding: padding,
    onTap: onTap,
    child: child,
  );

  const WhiskerSurface._({
    required this.child,
    required this.variant,
    required this.padding,
    this.onTap,
    super.key,
  });

  final Widget child;
  final WhiskerSurfaceVariant variant;
  final WhiskerSurfacePadding padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return switch (variant) {
      WhiskerSurfaceVariant.card => _buildSurface(
        context: context,
        background: context.foundationsColors.surface2,
        elevation: 4,
      ),
      WhiskerSurfaceVariant.highSurface => _buildSurface(
        context: context,
        background: context.foundationsColors.surface4,
        elevation: 0,
      ),
      WhiskerSurfaceVariant.form => _buildSurface(
        context: context,
        background: context.foundationsColors.surface3,
        elevation: 0,
      ),
    };
  }

  Widget _buildSurface({
    required BuildContext context,
    required Color background,
    required double elevation,
  }) {
    final content = Padding(padding: _resolvePadding(), child: child);
    final borderRadius = _resolveRadius();

    return Material(
      color: background,
      elevation: elevation,
      shape: RoundedRectangleBorder(borderRadius: borderRadius),
      child: onTap == null
          ? content
          : InkWell(borderRadius: borderRadius, onTap: onTap, child: content),
    );
  }

  BorderRadius _resolveRadius() {
    return BorderRadius.circular(switch (variant) {
      WhiskerSurfaceVariant.card => WhiskerRadius.medium,
      WhiskerSurfaceVariant.highSurface => WhiskerRadius.small,
      WhiskerSurfaceVariant.form => WhiskerRadius.large,
    });
  }

  EdgeInsets _resolvePadding() => switch (padding) {
    WhiskerSurfacePadding.compactVertical => const EdgeInsets.symmetric(
      vertical: WhiskerSpacing.small,
      horizontal: WhiskerSpacing.medium1,
    ),
    WhiskerSurfacePadding.compactHorizontal => const EdgeInsets.symmetric(
      vertical: WhiskerSpacing.medium1,
      horizontal: WhiskerSpacing.small,
    ),
    WhiskerSurfacePadding.compact => const EdgeInsets.all(WhiskerSpacing.small),
    WhiskerSurfacePadding.comfortable => const EdgeInsets.all(
      WhiskerSpacing.medium1,
    ),
  };
}
