// dart format width=80
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AppGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:ui_kit/widgetbook/buttons/styled_elebated_button_wb.dart'
    as _ui_kit_widgetbook_buttons_styled_elebated_button_wb;
import 'package:ui_kit/widgetbook/dialogs/confirmation_wb.dart'
    as _ui_kit_widgetbook_dialogs_confirmation_wb;
import 'package:ui_kit/widgetbook/layout/surface_wb.dart'
    as _ui_kit_widgetbook_layout_surface_wb;
import 'package:widgetbook/widgetbook.dart' as _widgetbook;

final directories = <_widgetbook.WidgetbookNode>[
  _widgetbook.WidgetbookFolder(
    name: 'widgets',
    children: [
      _widgetbook.WidgetbookFolder(
        name: 'buttons',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'StyledElevatedButton',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _ui_kit_widgetbook_buttons_styled_elebated_button_wb
                    .styledElevatedButtonPlaygroundUseCase,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Primary',
                builder: _ui_kit_widgetbook_buttons_styled_elebated_button_wb
                    .styledElevatedButtonPrimaryUseCase,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Primary - custom child',
                builder: _ui_kit_widgetbook_buttons_styled_elebated_button_wb
                    .styledElevatedButtonPrimaryCustomChildUseCase,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Primary - disabled',
                builder: _ui_kit_widgetbook_buttons_styled_elebated_button_wb
                    .styledElevatedButtonPrimaryDisabledUseCase,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Remove',
                builder: _ui_kit_widgetbook_buttons_styled_elebated_button_wb
                    .styledElevatedButtonRemoveUseCase,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Remove - disabled',
                builder: _ui_kit_widgetbook_buttons_styled_elebated_button_wb
                    .styledElevatedButtonRemoveDisabledUseCase,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Secondary',
                builder: _ui_kit_widgetbook_buttons_styled_elebated_button_wb
                    .styledElevatedButtonSecondaryUseCase,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Secondary - disabled',
                builder: _ui_kit_widgetbook_buttons_styled_elebated_button_wb
                    .styledElevatedButtonSecondaryDisabledUseCase,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'dialogs',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'ConfirmationDialog',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Default',
                builder: _ui_kit_widgetbook_dialogs_confirmation_wb
                    .confirmationDialogDefaultUseCase,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Long Scrollable Content',
                builder: _ui_kit_widgetbook_dialogs_confirmation_wb
                    .confirmationDialogLongContentUseCase,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'No Title',
                builder: _ui_kit_widgetbook_dialogs_confirmation_wb
                    .confirmationDialogNoTitleUseCase,
              ),
            ],
          ),
        ],
      ),
      _widgetbook.WidgetbookFolder(
        name: 'layout',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'WhiskerSurface',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Card',
                builder: _ui_kit_widgetbook_layout_surface_wb
                    .whiskerSurfaceCardUseCase,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Card - tappable',
                builder: _ui_kit_widgetbook_layout_surface_wb
                    .whiskerSurfaceCardTappableUseCase,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Form Surface',
                builder: _ui_kit_widgetbook_layout_surface_wb
                    .whiskerSurfaceFormUseCase,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'High Surface',
                builder: _ui_kit_widgetbook_layout_surface_wb
                    .whiskerSurfaceHighUseCase,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Padding Variants',
                builder: _ui_kit_widgetbook_layout_surface_wb
                    .whiskerSurfacePaddingUseCase,
              ),
            ],
          ),
        ],
      ),
    ],
  ),
];
