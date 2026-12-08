import 'package:app_ui_kit/src/atoms/app_button.dart';
import 'package:app_ui_kit/src/atoms/app_button_variant.dart';
import 'package:app_ui_kit/src/atoms/app_gap.dart';
import 'package:app_ui_kit/src/foundations/app_gap_size.dart';
import 'package:app_ui_kit/src/foundations/app_layout.dart';
import 'package:app_ui_kit/src/molecules/app_state_message.dart';
import 'package:flutter/material.dart';

/// Mensaje de error con un botón para reintentar.
class AppErrorState extends StatelessWidget {
  /// Crea un estado de error con el [message] indicado.
  const AppErrorState({
    super.key,
    required this.message,
    this.onRetry,
    this.title = 'Algo salió mal',
    this.retryLabel = 'Reintentar',
  });

  /// Descripción del error.
  final String message;

  /// Acción de reintentar. Si es `null`, no se muestra el botón.
  final VoidCallback? onRetry;

  /// Título del estado de error.
  final String title;

  /// Texto del botón de reintentar.
  final String retryLabel;

  @override
  Widget build(BuildContext context) {
    final VoidCallback? retryCallback = onRetry;

    return Center(
      child: Padding(
        padding: AppLayout.statePadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            AppStateMessage(
              title: title,
              message: message,
              icon: Icons.cloud_off_outlined,
              iconColor: Theme.of(context).colorScheme.error,
            ),
            if (retryCallback != null) ...<Widget>[
              const AppGap.vertical(AppGapSize.lg),
              AppButton(
                label: retryLabel,
                onPressed: retryCallback,
                variant: AppButtonVariant.outlined,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
