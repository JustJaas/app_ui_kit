import 'package:app_ui_kit/src/atoms/app_button.dart';
import 'package:app_ui_kit/src/atoms/app_button_size.dart';
import 'package:app_ui_kit/src/atoms/app_button_variant.dart';
import 'package:app_ui_kit/src/atoms/app_gap.dart';
import 'package:app_ui_kit/src/atoms/app_text.dart';
import 'package:app_ui_kit/src/atoms/app_text_variant.dart';
import 'package:app_ui_kit/src/foundations/app_gap_size.dart';
import 'package:flutter/material.dart';

/// Bloque de una pantalla: un título (con una acción opcional a la derecha)
/// seguido de su contenido.
class AppSection extends StatelessWidget {
  /// Crea una sección con el [title] y el [child] indicados.
  const AppSection({
    super.key,
    required this.title,
    required this.child,
    this.actionLabel,
    this.onAction,
  });

  /// Título de la sección.
  final String title;

  /// Contenido de la sección.
  final Widget child;

  /// Texto de la acción (solo se muestra si hay [onAction]).
  final String? actionLabel;

  /// Acción de la sección (por ejemplo, "Ver todo").
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final String? actionText = actionLabel;
    final VoidCallback? actionCallback = onAction;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: AppText(title, variant: AppTextVariant.titleMedium),
            ),
            if (actionText != null && actionCallback != null)
              AppButton(
                label: actionText,
                variant: AppButtonVariant.text,
                size: AppButtonSize.small,
                onPressed: actionCallback,
              ),
          ],
        ),
        const AppGap.vertical(AppGapSize.sm),
        child,
      ],
    );
  }
}
