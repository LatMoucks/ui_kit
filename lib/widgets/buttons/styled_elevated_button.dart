import 'package:flutter/material.dart';
import 'package:ui_kit/foundations_theme/extensions.dart';

class StyledElevatedButton extends StatelessWidget {
  const StyledElevatedButton({
    super.key,
    this.text,
    this.child,
    this.onPressed,
    @Deprecated('To disable a button set onPressed to null')
    this.disabled = false,
    this.width,
    this.constraints = _defaultConstraints,
    required this.variant,
  });

  factory StyledElevatedButton.primary({
    Key? key,
    String? text,
    Widget? child,
    VoidCallback? onPressed,
    @Deprecated('To disable a button set onPressed to null')
    bool disabled = false,
    double? width,
    BoxConstraints? constraints,
  }) {
    return StyledElevatedButton(
      key: key,
      text: text,
      child: child,
      onPressed: onPressed,
      width: width,
      constraints: constraints ?? _defaultConstraints,
      variant: _ButtonVariant.primary,
    );
  }

  factory StyledElevatedButton.secondary({
    Key? key,
    String? text,
    Widget? child,
    VoidCallback? onPressed,
    @Deprecated('To disable a button set onPressed to null')
    bool disabled = false,
    double? width,
    BoxConstraints? constraints,
  }) {
    return StyledElevatedButton(
      key: key,
      text: text,
      child: child,
      onPressed: onPressed,
      disabled: disabled,
      width: width,
      constraints: constraints ?? _defaultConstraints,
      variant: _ButtonVariant.secondary,
    );
  }

  factory StyledElevatedButton.remove({
    Key? key,
    String? text,
    Widget? child,
    VoidCallback? onPressed,
    @Deprecated('To disable a button set onPressed to null')
    bool disabled = false,
    double? width,
    BoxConstraints? constraints,
  }) {
    return StyledElevatedButton(
      key: key,
      text: text,
      child: child,
      onPressed: onPressed,
      disabled: disabled,
      width: width,
      constraints: constraints ?? _defaultConstraints,
      variant: _ButtonVariant.remove,
    );
  }

  factory StyledElevatedButton.custom({
    Key? key,
    String? text,
    Widget? child,
    VoidCallback? onPressed,
    @Deprecated('To disable a button set onPressed to null')
    bool disabled = false,
    double? width,
    BoxConstraints? constraints,
    required _ButtonVariant variant,
  }) {
    return StyledElevatedButton(
      key: key,
      text: text,
      child: child,
      onPressed: onPressed,
      disabled: disabled,
      width: width,
      constraints: constraints ?? _defaultConstraints,
      variant: variant,
    );
  }

  final String? text;
  final Widget? child;
  final double? width;
  final BoxConstraints constraints;
  final VoidCallback? onPressed;
  final bool disabled;
  final _ButtonVariant variant;

  static const _defaultConstraints = BoxConstraints(maxWidth: 400.0);

  @override
  Widget build(BuildContext context) {
    final colors = context.foundationsColors;
    final textTheme = context.foundationsText;

    final isDisabled = disabled || onPressed == null;

    final (bg, fg, border) = _resolveColors(colors, isDisabled);

    final style = ButtonStyle(
      backgroundColor: WidgetStateProperty.all(Colors.green),
      foregroundColor: WidgetStateProperty.all(Colors.purple),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed) ||
            states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.focused)) {
          return fg.withValues(alpha: 0.08);
        }
        return null;
      }),
      elevation: WidgetStateProperty.all(2),
      shadowColor: WidgetStateProperty.all(Colors.transparent),
      padding: WidgetStateProperty.all(
        const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      ),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(70),
          side: border ?? BorderSide.none,
        ),
      ),
    );

    final label =
        child ??
        Text(text ?? '', style: textTheme.subheader1.copyWith(color: fg));

    return Container(
      width: width,
      constraints: constraints,
      child: ElevatedButton(
        style: style,
        onPressed: onPressed,
        child: FittedBox(fit: BoxFit.fitWidth, child: label),
      ),
    );
  }

  (Color bg, Color fg, BorderSide? border) _resolveColors(
    dynamic colors,
    bool isDisabled,
  ) {
    if (isDisabled) {
      return (colors.stroke1, colors.text3, null);
    }

    switch (variant) {
      case _ButtonVariant.primary:
        return (colors.primary, colors.surface3, null);
      case _ButtonVariant.secondary:
        return (
          colors.surface3,
          colors.text1,
          BorderSide(width: 2, color: colors.stroke2),
        );
      case _ButtonVariant.remove:
        return (colors.error, colors.surface3, null);
    }
  }
}

enum _ButtonVariant { primary, secondary, remove }
