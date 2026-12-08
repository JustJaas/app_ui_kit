import 'package:app_ui_kit/src/atoms/app_button.dart';
import 'package:app_ui_kit/src/atoms/app_button_size.dart';
import 'package:app_ui_kit/src/atoms/app_button_variant.dart';
import 'package:app_ui_kit/src/atoms/app_gap.dart';
import 'package:app_ui_kit/src/atoms/app_icon.dart';
import 'package:app_ui_kit/src/atoms/app_icon_button.dart';
import 'package:app_ui_kit/src/atoms/app_text.dart';
import 'package:app_ui_kit/src/atoms/app_text_variant.dart';
import 'package:app_ui_kit/src/common/app_status_type.dart';
import 'package:app_ui_kit/src/foundations/app_gap_size.dart';
import 'package:app_ui_kit/src/foundations/app_layout.dart';
import 'package:app_ui_kit/src/foundations/app_shapes.dart';
import 'package:app_ui_kit/src/foundations/app_status_colors.dart';
import 'package:flutter/material.dart';

/// Mensaje destacado dentro de una pantalla (información, éxito, advertencia
/// o error), con una acción y un botón de cerrar opcionales.
class AppBanner extends StatelessWidget {
  /// Crea un banner con el [message] indicado.
  const AppBanner({
    super.key,
    required this.message,
    this.title,
    this.type = AppStatusType.info,
    this.actionLabel,
    this.onAction,
    this.onClose,
  });

  /// Mensaje principal.
  final String message;

  /// Título opcional, sobre el mensaje.
  final String? title;

  /// Tipo de mensaje; define los colores y el ícono.
  final AppStatusType type;

  /// Texto del botón de acción (solo se muestra si hay [onAction]).
  final String? actionLabel;

  /// Acción del banner.
  final VoidCallback? onAction;

  /// Si no es `null`, se muestra un botón para cerrar el banner.
  final VoidCallback? onClose;

  IconData get _icon {
    return switch (type) {
      AppStatusType.info => Icons.info_outline,
      AppStatusType.success => Icons.check_circle_outline,
      AppStatusType.warning => Icons.warning_amber_outlined,
      AppStatusType.error => Icons.error_outline,
    };
  }

  @override
  Widget build(BuildContext context) {
    final AppStatusColors colors = AppStatusColors.of(context, type);
    final String? titleText = title;
    final String? actionText = actionLabel;
    final VoidCallback? actionCallback = onAction;

    return Container(
      padding: AppLayout.bannerPadding,
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: AppShapes.banner,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppIcon(_icon, color: colors.accent),
          const AppGap.horizontal(AppGapSize.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                if (titleText != null)
                  AppText(
                    titleText,
                    variant: AppTextVariant.titleSmall,
                    color: colors.foreground,
                  ),
                AppText(message, color: colors.foreground),
                if (actionText != null && actionCallback != null)
                  AppButton(
                    label: actionText,
                    variant: AppButtonVariant.text,
                    size: AppButtonSize.small,
                    color: colors.foreground,
                    onPressed: actionCallback,
                  ),
              ],
            ),
          ),
          if (onClose != null)
            AppIconButton(
              icon: Icons.close,
              tooltip: 'Cerrar',
              color: colors.foreground,
              onPressed: onClose,
            ),
        ],
      ),
    );
  }
}
