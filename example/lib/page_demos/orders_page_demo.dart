import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:app_ui_kit_showcase/data/orders_sample_data.dart';
import 'package:app_ui_kit_showcase/widgets/variation_menu.dart';
import 'package:flutter/material.dart';

class OrdersPageDemo extends StatefulWidget {
  const OrdersPageDemo({super.key});

  @override
  State<OrdersPageDemo> createState() => _OrdersPageDemoState();
}

// El State es privado y vive junto a su widget (convención de Flutter).
class _OrdersPageDemoState extends State<OrdersPageDemo> {
  static const List<String> _variations = <String>[
    'Con datos',
    'Un solo pedido',
    'Textos largos',
    'Cargando',
    'Vacío',
    'Error de red',
  ];

  int _variation = 0;

  AppContentStatus get _status {
    return switch (_variation) {
      3 => AppContentStatus.loading,
      4 => AppContentStatus.empty,
      5 => AppContentStatus.error,
      _ => AppContentStatus.content,
    };
  }

  List<(String, String, String, AppStatusType)> get _orders {
    return switch (_variation) {
      1 => OrdersSampleData.orders.take(1).toList(),
      2 => OrdersSampleData.longOrders,
      _ => OrdersSampleData.orders,
    };
  }

  @override
  Widget build(BuildContext context) {
    final List<(String, String, String, AppStatusType)> orders = _orders;

    return AppListPage(
      title: 'Mis pedidos',
      status: _status,
      itemCount: orders.length,
      itemBuilder: (BuildContext context, int index) {
        final (String title, String detail, String status, AppStatusType type) =
            orders[index];
        return AppListItem(
          title: title,
          subtitle: detail,
          leading: const Icon(Icons.receipt_long_outlined),
          trailing: AppBadge(label: status, type: type),
          onTap: () {},
        );
      },
      header: const AppSearchField(hint: 'Buscar pedido'),
      actions: <Widget>[
        VariationMenu(
          labels: _variations,
          selectedIndex: _variation,
          onSelected: (int value) => setState(() => _variation = value),
        ),
      ],
      onRefresh: () async {},
      loadingMessage: 'Cargando pedidos...',
      emptyTitle: 'Aún no tienes pedidos',
      emptyMessage: 'Cuando hagas tu primera compra aparecerá aquí.',
      emptyIcon: Icons.shopping_bag_outlined,
      emptyActionLabel: 'Explorar productos',
      onEmptyAction: () {},
      errorMessage: 'Sin conexión a internet.',
      onRetry: () {},
    );
  }
}
