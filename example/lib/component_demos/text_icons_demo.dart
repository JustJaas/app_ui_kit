import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:app_ui_kit_showcase/widgets/variant_block.dart';
import 'package:flutter/material.dart';

class TextIconsDemo extends StatelessWidget {
  const TextIconsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return ListView(
      padding: AppLayout.screenPadding,
      children: <Widget>[
        VariantBlock(
          title: 'AppText',
          description: 'Cada variante de la escala tipográfica',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              for (final AppTextVariant variant in AppTextVariant.values)
                AppText('${variant.name} · Portal Remoto', variant: variant),
            ],
          ),
        ),
        const VariantBlock(
          title: 'AppIcon',
          description: 'Cuatro tamaños: small, medium, large y extraLarge',
          child: Row(
            children: <Widget>[
              AppIcon(Icons.star_outline, size: AppIconSize.small),
              AppGap.horizontal(AppGapSize.md),
              AppIcon(Icons.star_outline),
              AppGap.horizontal(AppGapSize.md),
              AppIcon(Icons.star_outline, size: AppIconSize.large),
              AppGap.horizontal(AppGapSize.md),
              AppIcon(Icons.star_outline, size: AppIconSize.extraLarge),
            ],
          ),
        ),
        VariantBlock(
          title: 'AppIconButton',
          description: 'Siempre con tooltip; con onPressed null queda deshabilitado',
          child: Row(
            children: <Widget>[
              AppIconButton(
                icon: Icons.favorite_border,
                tooltip: 'Me gusta',
                onPressed: () {},
              ),
              AppIconButton(
                icon: Icons.share_outlined,
                tooltip: 'Compartir',
                onPressed: () {},
              ),
              const AppIconButton(
                icon: Icons.delete_outline,
                tooltip: 'Eliminar',
                onPressed: null,
              ),
            ],
          ),
        ),
        VariantBlock(
          title: 'AppGap',
          description: 'Espacios de la escala, entre dos cuadros',
          child: Column(
            children: <Widget>[
              for (final AppGapSize size in AppGapSize.values)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Row(
                    children: <Widget>[
                      SizedBox(width: 56, child: AppText(size.name)),
                      Container(width: 16, height: 16, color: colorScheme.primary),
                      AppGap.horizontal(size),
                      Container(width: 16, height: 16, color: colorScheme.primary),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
