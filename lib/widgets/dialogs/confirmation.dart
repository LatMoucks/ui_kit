import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:ui_kit/foundations_theme/extensions.dart';
import 'package:ui_kit/widgets/buttons/styled_elevated_button.dart';

class _ConfirmationDialogScrollBehavior extends ScrollBehavior {
  @override
  Widget buildScrollbar(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) => RawScrollbar(
    controller: details.controller,
    padding: const EdgeInsets.only(right: 20),
    thumbVisibility: true,
    thickness: 3,
    radius: const Radius.circular(10),
    child: child,
  );
}

class ConfirmationDialog extends StatelessWidget {
  final String? title;
  final Widget content;
  final StyledElevatedButton? button;

  const ConfirmationDialog({
    required this.content,
    required this.button,
    super.key,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
      child: ScrollConfiguration(
        behavior: _ConfirmationDialogScrollBehavior(),
        child: Dialog(
          insetPadding:
              const EdgeInsets.all(32) + MediaQuery.paddingOf(context),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 48),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 24,
              children: [
                if (title != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      title!,
                      textAlign: TextAlign.center,
                      style: context.foundationsText.header2,
                    ),
                  ),
                Flexible(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: content,
                    ),
                  ),
                ),
                if (button != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: button,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
