import 'package:flutter/material.dart';
import 'package:ui_kit/widgets/layout/surface.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:widgetbook/widgetbook.dart';

@widgetbook.UseCase(name: 'Card', type: WhiskerSurface)
Widget whiskerSurfaceCardUseCase(BuildContext context) {
  final preset = context.knobs.list(
    label: 'Preset',
    options: const ['card', 'high', 'form'],
    initialOption: 'card',
  );

  final fontSize = context.knobs.double.slider(
    label: 'Text size',
    initialValue: 14,
    min: 10,
    max: 28,
    divisions: 18,
  );

  final surface = switch (preset) {
    'high' => WhiskerSurface.high(
      child: Text('Surface content', style: TextStyle(fontSize: fontSize)),
    ),
    'form' => WhiskerSurface.form(
      child: Text('Surface content', style: TextStyle(fontSize: fontSize)),
    ),
    _ => WhiskerSurface.card(
      child: Text('Surface content', style: TextStyle(fontSize: fontSize)),
    ),
  };

  return _wrap(surface);
}

@widgetbook.UseCase(name: 'Card - tappable', type: WhiskerSurface)
Widget whiskerSurfaceCardTappableUseCase(BuildContext context) {
  final fontSize = context.knobs.double.slider(
    label: 'Text size',
    initialValue: 14,
    min: 10,
    max: 28,
    divisions: 18,
  );

  return _wrap(
    WhiskerSurface.card(
      onTap: () {},
      child: Text('Card surface content', style: TextStyle(fontSize: fontSize)),
    ),
  );
}

@widgetbook.UseCase(name: 'High Surface', type: WhiskerSurface)
Widget whiskerSurfaceHighUseCase(BuildContext context) {
  final fontSize = context.knobs.double.slider(
    label: 'Text size',
    initialValue: 14,
    min: 10,
    max: 28,
    divisions: 18,
  );

  return _wrap(
    WhiskerSurface.high(
      child: Text('High surface content', style: TextStyle(fontSize: fontSize)),
    ),
  );
}

@widgetbook.UseCase(name: 'Form Surface', type: WhiskerSurface)
Widget whiskerSurfaceFormUseCase(BuildContext context) {
  final fontSize = context.knobs.double.slider(
    label: 'Text size',
    initialValue: 14,
    min: 10,
    max: 28,
    divisions: 18,
  );

  return _wrap(
    WhiskerSurface.form(
      child: Text('Form surface content', style: TextStyle(fontSize: fontSize)),
    ),
  );
}

@widgetbook.UseCase(name: 'Padding Variants', type: WhiskerSurface)
Widget whiskerSurfacePaddingUseCase(BuildContext context) {
  final fontSize = context.knobs.int
      .slider(
        label: 'Text size',
        initialValue: 14,
        min: 10,
        max: 28,
        divisions: 18,
      )
      .toDouble();

  return _wrap(
    Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        WhiskerSurface.card(
          padding: WhiskerSurfacePadding.compactVertical,
          child: Text('Compact Vertical', style: TextStyle(fontSize: fontSize)),
        ),
        const SizedBox(height: 16),
        WhiskerSurface.card(
          padding: WhiskerSurfacePadding.compactHorizontal,
          child: Text(
            'Compact Horizontal',
            style: TextStyle(fontSize: fontSize),
          ),
        ),
        const SizedBox(height: 16),
        WhiskerSurface.card(
          padding: WhiskerSurfacePadding.compact,
          child: Text('Compact', style: TextStyle(fontSize: fontSize)),
        ),
        const SizedBox(height: 16),
        WhiskerSurface.card(
          padding: WhiskerSurfacePadding.comfortable,
          child: Text('Comfortable', style: TextStyle(fontSize: fontSize)),
        ),
      ],
    ),
  );
}

Widget _wrap(Widget child) {
  return Scaffold(
    body: Center(
      child: Padding(padding: const EdgeInsets.all(24), child: child),
    ),
  );
}
