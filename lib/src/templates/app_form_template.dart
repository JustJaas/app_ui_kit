import 'package:app_ui_kit/src/atoms/app_gap.dart';
import 'package:app_ui_kit/src/atoms/app_text.dart';
import 'package:app_ui_kit/src/atoms/app_text_variant.dart';
import 'package:app_ui_kit/src/foundations/app_dimensions.dart';
import 'package:app_ui_kit/src/foundations/app_gap_size.dart';
import 'package:app_ui_kit/src/foundations/app_layout.dart';
import 'package:flutter/material.dart';

/// Plantilla para pantallas con un formulario (inicio de sesión, registro,
/// edición de datos).
class AppFormTemplate extends StatelessWidget {
  /// Crea la plantilla con los [fields] y la [primaryAction] indicados.
  const AppFormTemplate({
    super.key,
    required this.title,
    required this.fields,
    required this.primaryAction,
    this.appBarTitle,
    this.description,
    this.banner,
    this.secondaryAction,
    this.actions,
  });

  /// Título del formulario, dentro del cuerpo.
  final String title;

  /// Campos del formulario, que se separan con un espacio estándar.
  final List<Widget> fields;

  /// Acción principal (por ejemplo, un `AppButton` de ancho completo).
  final Widget primaryAction;

  /// Título de la barra superior. Si es `null` y no hay [actions], no se
  /// muestra barra superior.
  final String? appBarTitle;

  /// Texto breve que explica qué se pide.
  final String? description;

  /// Mensaje opcional sobre los campos (por ejemplo, un `AppBanner` de error).
  final Widget? banner;

  /// Acción de menor énfasis, bajo la principal.
  final Widget? secondaryAction;

  /// Acciones al final de la barra superior.
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final String? barTitle = appBarTitle;
    final String? descriptionText = description;
    final Widget? bannerWidget = banner;
    final Widget? secondaryWidget = secondaryAction;

    return Scaffold(
      appBar: (barTitle == null && actions == null)
          ? null
          : AppBar(
              title: barTitle == null
                  ? null
                  : AppText(barTitle, variant: AppTextVariant.titleLarge),
              actions: actions,
            ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.formMaxWidth,
            ),
            child: SingleChildScrollView(
              padding: AppLayout.formPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  AppText(title, variant: AppTextVariant.headlineSmall),
                  if (descriptionText != null) ...<Widget>[
                    const AppGap.vertical(AppGapSize.sm),
                    AppText(
                      descriptionText,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ],
                  const AppGap.vertical(AppGapSize.lg),
                  if (bannerWidget != null) ...<Widget>[
                    bannerWidget,
                    const AppGap.vertical(AppGapSize.md),
                  ],
                  for (final Widget field in fields) ...<Widget>[
                    field,
                    const AppGap.vertical(AppGapSize.md),
                  ],
                  const AppGap.vertical(AppGapSize.sm),
                  primaryAction,
                  if (secondaryWidget != null) ...<Widget>[
                    const AppGap.vertical(AppGapSize.sm),
                    secondaryWidget,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
