import 'package:app_ui_kit/src/atoms/app_loader.dart';
import 'package:app_ui_kit/src/atoms/app_text.dart';
import 'package:app_ui_kit/src/atoms/app_text_variant.dart';
import 'package:app_ui_kit/src/common/app_content_status.dart';
import 'package:app_ui_kit/src/organisms/app_error_state.dart';
import 'package:app_ui_kit/src/templates/app_detail_template.dart';
import 'package:flutter/material.dart';

/// Página de detalle lista para usar: `AppDetailTemplate` más el manejo de los
/// estados cargando y error.
///
/// Los estados `content` y `empty` muestran el contenido ([header] y
/// [sections]); cargando y error reemplazan la pantalla por un loader o por un
/// mensaje con botón de reintentar.
class AppDetailPage extends StatelessWidget {
  /// Crea la página con el [title] y el [status] indicados.
  const AppDetailPage({
    super.key,
    required this.title,
    required this.status,
    this.header = const SizedBox.shrink(),
    this.sections = const <Widget>[],
    this.banner,
    this.actions,
    this.bottomAction,
    this.loadingMessage = 'Cargando...',
    this.errorMessage = 'Algo salió mal.',
    this.onRetry,
  });

  /// Título de la barra superior.
  final String title;

  /// Estado actual del contenido.
  final AppContentStatus status;

  /// Cabecera con la identidad del elemento.
  final Widget header;

  /// Secciones del detalle.
  final List<Widget> sections;

  /// Aviso opcional sobre la cabecera.
  final Widget? banner;

  /// Acciones al final de la barra superior.
  final List<Widget>? actions;

  /// Acción fija al pie de la página.
  final Widget? bottomAction;

  /// Mensaje bajo el indicador mientras carga.
  final String loadingMessage;

  /// Mensaje del estado de error.
  final String errorMessage;

  /// Acción de reintentar del estado de error.
  final VoidCallback? onRetry;

  Widget _buildMessagePage(Widget body) {
    return Scaffold(
      appBar: AppBar(
        title: AppText(title, variant: AppTextVariant.titleLarge),
        actions: actions,
      ),
      body: body,
    );
  }

  @override
  Widget build(BuildContext context) {
    return switch (status) {
      AppContentStatus.loading =>
        _buildMessagePage(Center(child: AppLoader(message: loadingMessage))),
      AppContentStatus.error => _buildMessagePage(
          AppErrorState(message: errorMessage, onRetry: onRetry),
        ),
      AppContentStatus.content || AppContentStatus.empty => AppDetailTemplate(
          title: title,
          actions: actions,
          banner: banner,
          header: header,
          sections: sections,
          bottomAction: bottomAction,
        ),
    };
  }
}
