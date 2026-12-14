import 'package:app_ui_kit/src/atoms/app_gap.dart';
import 'package:app_ui_kit/src/atoms/app_loader.dart';
import 'package:app_ui_kit/src/common/app_content_status.dart';
import 'package:app_ui_kit/src/tokens/app_gap_size.dart';
import 'package:app_ui_kit/src/tokens/app_layout.dart';
import 'package:app_ui_kit/src/organisms/app_empty_state.dart';
import 'package:app_ui_kit/src/organisms/app_error_state.dart';
import 'package:app_ui_kit/src/templates/app_list_template.dart';
import 'package:flutter/material.dart';

/// Página de lista lista para usar: `AppListTemplate` más el manejo de los
/// cuatro estados (cargando, con datos, vacío y error).
///
/// No sabe de dónde vienen los datos: la app le indica el [status] y cómo
/// dibujar cada elemento con [itemBuilder].
class AppListPage extends StatelessWidget {
  /// Crea la página con el [title], el [status] y los elementos indicados.
  const AppListPage({
    super.key,
    required this.title,
    required this.status,
    required this.itemCount,
    required this.itemBuilder,
    this.header,
    this.actions,
    this.floatingActionButton,
    this.onRefresh,
    this.loadingMessage = 'Cargando...',
    this.emptyTitle = 'No hay elementos',
    this.emptyMessage,
    this.emptyIcon = Icons.inbox_outlined,
    this.emptyActionLabel,
    this.onEmptyAction,
    this.errorMessage = 'Algo salió mal.',
    this.onRetry,
  });

  /// Título de la barra superior.
  final String title;

  /// Estado actual del contenido.
  final AppContentStatus status;

  /// Cantidad de elementos (se usa cuando [status] es `content`).
  final int itemCount;

  /// Dibuja el elemento de la posición indicada.
  final IndexedWidgetBuilder itemBuilder;

  /// Zona bajo la barra superior (por ejemplo, un `AppSearchField`).
  final Widget? header;

  /// Acciones al final de la barra superior.
  final List<Widget>? actions;

  /// Botón flotante de la página.
  final Widget? floatingActionButton;

  /// Si no es `null`, la lista se puede recargar arrastrando hacia abajo.
  final RefreshCallback? onRefresh;

  /// Mensaje bajo el indicador mientras carga.
  final String loadingMessage;

  /// Título del estado vacío.
  final String emptyTitle;

  /// Mensaje del estado vacío.
  final String? emptyMessage;

  /// Ícono del estado vacío.
  final IconData emptyIcon;

  /// Texto de la acción del estado vacío.
  final String? emptyActionLabel;

  /// Acción del estado vacío.
  final VoidCallback? onEmptyAction;

  /// Mensaje del estado de error.
  final String errorMessage;

  /// Acción de reintentar del estado de error.
  final VoidCallback? onRetry;

  Widget _buildList() {
    final Widget list = ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: AppLayout.listEndPadding,
      itemCount: itemCount,
      separatorBuilder: (BuildContext context, int index) =>
          const AppGap.vertical(AppGapSize.sm),
      itemBuilder: itemBuilder,
    );
    final RefreshCallback? refresh = onRefresh;
    return refresh == null
        ? list
        : RefreshIndicator(onRefresh: refresh, child: list);
  }

  Widget _buildBody() {
    return switch (status) {
      AppContentStatus.loading => Center(
        child: AppLoader(message: loadingMessage),
      ),
      AppContentStatus.error => AppErrorState(
        message: errorMessage,
        onRetry: onRetry,
      ),
      AppContentStatus.empty => AppEmptyState(
        title: emptyTitle,
        message: emptyMessage,
        icon: emptyIcon,
        actionLabel: emptyActionLabel,
        onAction: onEmptyAction,
      ),
      AppContentStatus.content => _buildList(),
    };
  }

  @override
  Widget build(BuildContext context) {
    return AppListTemplate(
      title: title,
      actions: actions,
      header: header,
      floatingActionButton: floatingActionButton,
      body: _buildBody(),
    );
  }
}
