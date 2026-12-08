import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:app_ui_kit_showcase/widgets/variant_block.dart';
import 'package:flutter/material.dart';

class ListItemsDemo extends StatelessWidget {
  const ListItemsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: AppLayout.screenPadding,
      children: <Widget>[
        const VariantBlock(
          title: 'AppListItem',
          description: 'Con ícono y badge, solo con título y con textos largos',
          child: Column(
            children: <Widget>[
              AppListItem(
                title: 'Pedido #1042',
                subtitle: '3 productos · S/ 45.90',
                leading: Icon(Icons.receipt_long_outlined),
                trailing: AppBadge(label: 'Entregado', type: AppStatusType.success),
              ),
              AppGap.vertical(AppGapSize.sm),
              AppListItem(title: 'Solo título'),
              AppGap.vertical(AppGapSize.sm),
              AppListItem(
                title:
                    'Un título extremadamente largo que ocupa varias líneas y se corta con puntos suspensivos',
                subtitle:
                    'Un subtítulo también largo que tampoco debe romper el diseño de la fila en ningún caso',
                trailing: AppBadge(label: 'En camino'),
              ),
            ],
          ),
        ),
        VariantBlock(
          title: 'AppSection',
          description: 'Título con una acción opcional',
          child: AppSection(
            title: 'Actividad reciente',
            actionLabel: 'Ver todo',
            onAction: () {},
            child: const AppListItem(title: 'Reseña publicada', subtitle: 'Hace 1 semana'),
          ),
        ),
        const VariantBlock(
          title: 'AppStateMessage',
          description: 'Ícono, título y mensaje: la base de los estados vacío y error',
          child: AppStateMessage(
            title: 'Sin resultados',
            message: 'Prueba con otra búsqueda.',
            icon: Icons.search_off,
          ),
        ),
      ],
    );
  }
}
