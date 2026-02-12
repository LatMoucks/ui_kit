import 'package:flutter/material.dart';
import 'package:ui_kit/foundations_theme/extensions.dart';
import 'package:ui_kit/widgets/buttons/styled_elevated_button.dart';
import 'package:ui_kit/widgets/dialogs/confirmation.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _wrap(Widget child) {
  return Scaffold(
    backgroundColor: Colors.transparent,
    body: Center(
      child: Padding(padding: const EdgeInsets.all(24), child: child),
    ),
  );
}

@widgetbook.UseCase(name: 'Default', type: ConfirmationDialog)
Widget confirmationDialogDefaultUseCase(BuildContext context) {
  return _wrap(
    ConfirmationDialog(
      title: 'Confirmation',
      content: Text(
        'Are you sure you want to continue?',
        style: context.foundationsText.subheader3,
      ),
      button: StyledElevatedButton.primary(text: 'Confirm', onPressed: () {}),
    ),
  );
}

@widgetbook.UseCase(name: 'No Title', type: ConfirmationDialog)
Widget confirmationDialogNoTitleUseCase(BuildContext context) {
  return _wrap(
    ConfirmationDialog(
      title: null,
      content: Text(
        'Generic confirmation content.',
        style: context.foundationsText.subheader3,
      ),
      button: StyledElevatedButton.primary(text: 'Close', onPressed: () {}),
    ),
  );
}

@widgetbook.UseCase(name: 'Long Scrollable Content', type: ConfirmationDialog)
Widget confirmationDialogLongContentUseCase(BuildContext context) {
  final longContent = Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: List.generate(
      50,
      (i) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          'Line ${i + 1}: generic dialog content',
          style: context.foundationsText.subheader3,
        ),
      ),
    ),
  );

  return _wrap(
    ConfirmationDialog(
      title: 'Scrollable Dialog',
      content: longContent,
      button: StyledElevatedButton.primary(text: 'Done', onPressed: () {}),
    ),
  );
}
