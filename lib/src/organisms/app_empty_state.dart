import 'package:app_ui_kit/src/atoms/app_button.dart';
import 'package:app_ui_kit/src/atoms/app_button_variant.dart';
import 'package:app_ui_kit/src/atoms/app_gap.dart';
import 'package:app_ui_kit/src/foundations/app_gap_size.dart';
import 'package:app_ui_kit/src/foundations/app_layout.dart';
import 'package:app_ui_kit/src/molecules/app_state_message.dart';
import 'package:flutter/material.dart';

/// Mensaje de "no hay nada que mostrar": ícono, título, mensaje y una acción
/// opcional.
class AppEmptyState extends StatelessWidget {
  /// Crea un estado vacío con el [title] indicado.
  const AppEmptyState({
    super.key,
    required this.title,
    this.message,
    this.icon = Icons.inbox_outlined,
    this.iconColor,
    this.actionLabel,
    this.onAction,
  });

  /// Título principal.
  final String title;

  /// Mensaje explicativo debajo del título.
  final String? message;

  /// Ícono que ilustra el estado.
  final IconData icon;

  /// Color del ícono. Si es `null` usa un tono neutro del tema.
  final Color? iconColor;

  /// Texto del botón de acción (solo se muestra si hay [onAction]).
  final String? actionLabel;

  /// Acción del botón.
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final String? actionText = actionLabel;
    final VoidCallback? actionCallback = onAction;

    return Center(
      child: Padding(
        padding: AppLayout.statePadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            AppStateMessage(
              title: title,
              message: message,
              icon: icon,
              iconColor: iconColor,
            ),
            if (actionText != null && actionCallback != null) ...<Widget>[
              const AppGap.vertical(AppGapSize.lg),
              AppButton(
                label: actionText,
                onPressed: actionCallback,
                variant: AppButtonVariant.outlined,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
