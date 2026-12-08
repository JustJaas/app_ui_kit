import 'package:app_ui_kit/src/atoms/app_card.dart';
import 'package:app_ui_kit/src/atoms/app_card_variant.dart';
import 'package:app_ui_kit/src/atoms/app_gap.dart';
import 'package:app_ui_kit/src/atoms/app_text.dart';
import 'package:app_ui_kit/src/atoms/app_text_variant.dart';
import 'package:app_ui_kit/src/foundations/app_gap_size.dart';
import 'package:flutter/material.dart';

/// Fila de una lista: un elemento inicial opcional, título, subtítulo y un
/// elemento final opcional, dentro de una tarjeta con borde.
class AppListItem extends StatelessWidget {
  /// Crea una fila de lista con el [title] indicado.
  const AppListItem({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
  });

  /// Texto principal.
  final String title;

  /// Texto secundario, debajo del título.
  final String? subtitle;

  /// Elemento al inicio de la fila (por ejemplo, un `AppAvatar` o un ícono).
  final Widget? leading;

  /// Elemento al final de la fila (por ejemplo, un `AppBadge`).
  final Widget? trailing;

  /// Si no es `null`, la fila es pulsable.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final String? subtitleText = subtitle;
    final Widget? leadingWidget = leading;
    final Widget? trailingWidget = trailing;

    return AppCard(
      variant: AppCardVariant.outlined,
      onTap: onTap,
      child: Row(
        children: <Widget>[
          if (leadingWidget != null) ...<Widget>[
            leadingWidget,
            const AppGap.horizontal(AppGapSize.md),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                AppText(title, variant: AppTextVariant.titleSmall, maxLines: 2),
                if (subtitleText != null)
                  AppText(
                    subtitleText,
                    variant: AppTextVariant.bodySmall,
                    color: colorScheme.onSurfaceVariant,
                    maxLines: 2,
                  ),
              ],
            ),
          ),
          if (trailingWidget != null) ...<Widget>[
            const AppGap.horizontal(AppGapSize.md),
            trailingWidget,
          ],
        ],
      ),
    );
  }
}
