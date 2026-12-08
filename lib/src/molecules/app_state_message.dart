import 'package:app_ui_kit/src/atoms/app_gap.dart';
import 'package:app_ui_kit/src/atoms/app_icon.dart';
import 'package:app_ui_kit/src/atoms/app_icon_size.dart';
import 'package:app_ui_kit/src/atoms/app_text.dart';
import 'package:app_ui_kit/src/atoms/app_text_variant.dart';
import 'package:app_ui_kit/src/foundations/app_gap_size.dart';
import 'package:flutter/material.dart';

/// Mensaje de un estado (vacío o error): ícono grande, título y mensaje,
/// centrados. Lo usan `AppEmptyState` y `AppErrorState`.
class AppStateMessage extends StatelessWidget {
  /// Crea el mensaje con el [title] indicado.
  const AppStateMessage({
    super.key,
    required this.title,
    this.message,
    this.icon = Icons.inbox_outlined,
    this.iconColor,
  });

  /// Título principal.
  final String title;

  /// Mensaje explicativo debajo del título.
  final String? message;

  /// Ícono que ilustra el estado.
  final IconData icon;

  /// Color del ícono. Si es `null` usa un tono neutro del tema.
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final String? messageText = message;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AppIcon(
          icon,
          size: AppIconSize.extraLarge,
          color: iconColor ?? colorScheme.outline,
        ),
        const AppGap.vertical(AppGapSize.md),
        AppText(
          title,
          variant: AppTextVariant.titleMedium,
          textAlign: TextAlign.center,
        ),
        if (messageText != null) ...<Widget>[
          const AppGap.vertical(AppGapSize.sm),
          AppText(
            messageText,
            color: colorScheme.onSurfaceVariant,
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}
