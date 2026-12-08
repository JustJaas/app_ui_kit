import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/test_app.dart';

Widget _listPage(AppContentStatus status, {VoidCallback? onRetry}) {
  return AppListPage(
    title: 'Pedidos',
    status: status,
    itemCount: 3,
    itemBuilder: (BuildContext context, int index) => Text('Elemento $index'),
    loadingMessage: 'Cargando pedidos...',
    emptyTitle: 'Sin pedidos',
    emptyActionLabel: 'Explorar',
    onEmptyAction: () {},
    errorMessage: 'Sin conexión.',
    onRetry: onRetry,
  );
}

void main() {
  group('AppListPage', () {
    testWidgets('cargando muestra el loader y su mensaje',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        TestApp.wrapPage(_listPage(AppContentStatus.loading)),
      );

      expect(find.byType(AppLoader), findsOneWidget);
      expect(find.text('Cargando pedidos...'), findsOneWidget);
    });

    testWidgets('con datos muestra los elementos', (WidgetTester tester) async {
      await tester.pumpWidget(
        TestApp.wrapPage(_listPage(AppContentStatus.content)),
      );

      expect(find.text('Elemento 0'), findsOneWidget);
      expect(find.text('Elemento 2'), findsOneWidget);
    });

    testWidgets('vacío muestra el título del estado vacío',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        TestApp.wrapPage(_listPage(AppContentStatus.empty)),
      );

      expect(find.text('Sin pedidos'), findsOneWidget);
      expect(find.text('Elemento 0'), findsNothing);
    });

    testWidgets('error muestra el mensaje y permite reintentar',
        (WidgetTester tester) async {
      int retries = 0;
      await tester.pumpWidget(
        TestApp.wrapPage(
          _listPage(AppContentStatus.error, onRetry: () => retries++),
        ),
      );

      expect(find.text('Sin conexión.'), findsOneWidget);

      await tester.tap(find.text('Reintentar'));

      expect(retries, 1);
    });
  });

  group('AppDetailPage', () {
    testWidgets('con datos muestra cabecera, secciones y acción inferior',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        TestApp.wrapPage(
          const AppDetailPage(
            title: 'Mi perfil',
            status: AppContentStatus.content,
            header: Text('Cabecera'),
            sections: <Widget>[Text('Sección 1')],
            bottomAction: Text('Editar'),
          ),
        ),
      );

      expect(find.text('Cabecera'), findsOneWidget);
      expect(find.text('Sección 1'), findsOneWidget);
      expect(find.text('Editar'), findsOneWidget);
    });

    testWidgets('cargando reemplaza el contenido por un loader',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        TestApp.wrapPage(
          const AppDetailPage(
            title: 'Mi perfil',
            status: AppContentStatus.loading,
            header: Text('Cabecera'),
          ),
        ),
      );

      expect(find.byType(AppLoader), findsOneWidget);
      expect(find.text('Cabecera'), findsNothing);
    });

    testWidgets('error muestra el mensaje y permite reintentar',
        (WidgetTester tester) async {
      int retries = 0;
      await tester.pumpWidget(
        TestApp.wrapPage(
          AppDetailPage(
            title: 'Mi perfil',
            status: AppContentStatus.error,
            errorMessage: 'No se pudo cargar.',
            onRetry: () => retries++,
          ),
        ),
      );

      expect(find.text('No se pudo cargar.'), findsOneWidget);

      await tester.tap(find.text('Reintentar'));

      expect(retries, 1);
    });
  });

  group('AppLoginPage', () {
    testWidgets('muestra el título, los campos y el botón',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        TestApp.wrapPage(
          AppLoginPage(
            title: 'Bienvenido',
            submitLabel: 'Entrar',
            onSubmit: (String email, String password) {},
          ),
        ),
      );

      expect(find.text('Bienvenido'), findsOneWidget);
      expect(find.byType(TextField), findsNWidgets(2));
      expect(find.text('Entrar'), findsOneWidget);
    });

    testWidgets('entrega el correo (sin espacios) y la contraseña escritos',
        (WidgetTester tester) async {
      String? email;
      String? password;
      await tester.pumpWidget(
        TestApp.wrapPage(
          AppLoginPage(
            title: 'Bienvenido',
            submitLabel: 'Entrar',
            onSubmit: (String e, String p) {
              email = e;
              password = p;
            },
          ),
        ),
      );

      await tester.enterText(find.byType(TextField).at(0), '  rick@ejemplo.com ');
      await tester.enterText(find.byType(TextField).at(1), 'secreto123');
      await tester.tap(find.text('Entrar'));

      expect(email, 'rick@ejemplo.com');
      expect(password, 'secreto123');
    });

    testWidgets('muestra los errores recibidos', (WidgetTester tester) async {
      await tester.pumpWidget(
        TestApp.wrapPage(
          AppLoginPage(
            title: 'Bienvenido',
            onSubmit: (String email, String password) {},
            emailError: 'Correo no válido',
            errorMessage: 'El servidor no respondió',
          ),
        ),
      );

      expect(find.text('Correo no válido'), findsOneWidget);
      expect(find.text('El servidor no respondió'), findsOneWidget);
    });

    testWidgets('mientras carga no entrega los datos',
        (WidgetTester tester) async {
      int submits = 0;
      await tester.pumpWidget(
        TestApp.wrapPage(
          AppLoginPage(
            title: 'Bienvenido',
            submitLabel: 'Entrar',
            isLoading: true,
            onSubmit: (String email, String password) => submits++,
          ),
        ),
      );

      await tester.tap(find.text('Entrar'));

      expect(submits, 0);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });
}
