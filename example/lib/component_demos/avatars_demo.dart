import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:app_ui_kit_showcase/widgets/variant_block.dart';
import 'package:flutter/material.dart';

class AvatarsDemo extends StatelessWidget {
  const AvatarsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: AppLayout.screenPadding,
      children: const <Widget>[
        VariantBlock(
          title: 'Tamaños',
          child: Row(
            children: <Widget>[
              AppAvatar(label: 'Rick Sanchez', size: AppAvatarSize.small),
              AppGap.horizontal(AppGapSize.md),
              AppAvatar(label: 'Rick Sanchez'),
              AppGap.horizontal(AppGapSize.md),
              AppAvatar(label: 'Rick Sanchez', size: AppAvatarSize.large),
            ],
          ),
        ),
        VariantBlock(
          title: 'Iniciales',
          description: 'Dos palabras muestran dos iniciales; una, solo una',
          child: Row(
            children: <Widget>[
              AppAvatar(label: 'María Quispe'),
              AppGap.horizontal(AppGapSize.md),
              AppAvatar(label: 'morty'),
            ],
          ),
        ),
        VariantBlock(
          title: 'Sin nombre',
          description: 'Muestra un ícono',
          child: Row(
            children: <Widget>[
              AppAvatar(),
              AppGap.horizontal(AppGapSize.md),
              AppAvatar(icon: Icons.storefront_outlined),
            ],
          ),
        ),
      ],
    );
  }
}
