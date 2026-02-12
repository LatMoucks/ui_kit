import 'package:flutter/material.dart';
import 'package:ui_kit/widgets/buttons/styled_elevated_button.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'Primary', type: StyledElevatedButton)
Widget styledElevatedButtonPrimaryUseCase(BuildContext context) {
  return _Scaffold(
    child: StyledElevatedButton.primary(
      text: context.knobs.string(label: 'Text', initialValue: 'Continue'),
      onPressed: () {},
      width: _widthKnob(context),
    ),
  );
}

@widgetbook.UseCase(name: 'Primary - disabled', type: StyledElevatedButton)
Widget styledElevatedButtonPrimaryDisabledUseCase(BuildContext context) {
  return _Scaffold(
    child: StyledElevatedButton.primary(
      text: context.knobs.string(label: 'Text', initialValue: 'Continue'),
      onPressed: null,
      width: _widthKnob(context),
    ),
  );
}

@widgetbook.UseCase(name: 'Primary - custom child', type: StyledElevatedButton)
Widget styledElevatedButtonPrimaryCustomChildUseCase(BuildContext context) {
  return _Scaffold(
    child: StyledElevatedButton.primary(
      onPressed: () {},
      width: _widthKnob(context),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.lock),
          SizedBox(width: 8),
          Text('Secure checkout'),
        ],
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'Secondary', type: StyledElevatedButton)
Widget styledElevatedButtonSecondaryUseCase(BuildContext context) {
  return _Scaffold(
    child: StyledElevatedButton.secondary(
      text: context.knobs.string(label: 'Text', initialValue: 'Cancel'),
      onPressed: () {},
      width: _widthKnob(context),
    ),
  );
}

@widgetbook.UseCase(name: 'Secondary - disabled', type: StyledElevatedButton)
Widget styledElevatedButtonSecondaryDisabledUseCase(BuildContext context) {
  return _Scaffold(
    child: StyledElevatedButton.secondary(
      text: context.knobs.string(label: 'Text', initialValue: 'Cancel'),
      onPressed: null,
      width: _widthKnob(context),
    ),
  );
}

@widgetbook.UseCase(name: 'Remove', type: StyledElevatedButton)
Widget styledElevatedButtonRemoveUseCase(BuildContext context) {
  return _Scaffold(
    child: StyledElevatedButton.remove(
      text: context.knobs.string(label: 'Text', initialValue: 'Remove'),
      onPressed: () {},
      width: _widthKnob(context),
    ),
  );
}

@widgetbook.UseCase(name: 'Remove - disabled', type: StyledElevatedButton)
Widget styledElevatedButtonRemoveDisabledUseCase(BuildContext context) {
  return _Scaffold(
    child: StyledElevatedButton.remove(
      text: context.knobs.string(label: 'Text', initialValue: 'Remove'),
      onPressed: null,
      width: _widthKnob(context),
    ),
  );
}

@widgetbook.UseCase(name: 'Playground', type: StyledElevatedButton)
Widget styledElevatedButtonPlaygroundUseCase(BuildContext context) {
  return _Scaffold(child: _Playground(context: context));
}

double? _widthKnob(BuildContext context) {
  final mode = context.knobs.list(
    label: 'Width',
    options: const ['hug', '240', '320', '400'],
    initialOption: 'hug',
  );

  switch (mode) {
    case '240':
      return 240;
    case '320':
      return 320;
    case '400':
      return 400;
    case 'hug':
    default:
      return null;
  }
}

class _Playground extends StatelessWidget {
  const _Playground({required this.context});

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    final variant = this.context.knobs.list(
      label: 'Variant',
      options: const ['primary', 'secondary', 'remove'],
      initialOption: 'primary',
    );

    final enabled = this.context.knobs.boolean(
      label: 'Enabled',
      initialValue: true,
    );

    final label = this.context.knobs.string(
      label: 'Text',
      initialValue: 'Button',
    );

    final useCustomChild = this.context.knobs.boolean(
      label: 'Use custom child',
      initialValue: false,
    );

    final width = _widthKnob(this.context);

    final child = useCustomChild
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.star),
              SizedBox(width: 8),
              Text('Featured'),
            ],
          )
        : null;

    final onPressed = enabled ? () {} : null;

    switch (variant) {
      case 'secondary':
        return StyledElevatedButton.secondary(
          text: child == null ? label : null,
          child: child,
          onPressed: onPressed,
          width: width,
        );
      case 'remove':
        return StyledElevatedButton.remove(
          text: child == null ? label : null,
          child: child,
          onPressed: onPressed,
          width: width,
        );
      case 'primary':
      default:
        return StyledElevatedButton.primary(
          text: child == null ? label : null,
          child: child,
          onPressed: onPressed,
          width: width,
        );
    }
  }
}

class _Scaffold extends StatelessWidget {
  const _Scaffold({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(padding: const EdgeInsets.all(24), child: child),
      ),
    );
  }
}
