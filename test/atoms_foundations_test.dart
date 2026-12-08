import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/test_app.dart';

void main() {
  group('AppText', () {
    testWidgets('usa el estilo de la variante', (WidgetTester tester) async {
      await tester.pumpWidget(
        TestApp.wrap(
          const AppText('Hola', variant: AppTextVariant.titleSmall),
        ),
      );

      final Text text = tester.widget<Text>(find.text('Hola'));

      expect(
        text.style?.fontSize,
        AppTypography.textTheme.titleSmall!.fontSize,
      );
    });

    testWidgets('corta con puntos suspensivos cuando hay maxLines',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        TestApp.wrap(const AppText('Texto largo', maxLines: 1)),
      );

      final Text text = tester.widget<Text>(find.text('Texto largo'));

      expect(text.maxLines, 1);
      expect(text.overflow, TextOverflow.ellipsis);
    });

    testWidgets('usa el color indicado', (WidgetTester tester) async {
      await tester.pumpWidget(
        TestApp.wrap(const AppText('Error', color: AppPalette.red600)),
      );

      expect(
        tester.widget<Text>(find.text('Error')).style?.color,
        AppPalette.red600,
      );
    });
  });

  group('AppIcon y AppIconButton', () {
    testWidgets('AppIcon respeta el tamaño de la escala',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        TestApp.wrap(const AppIcon(Icons.add, size: AppIconSize.large)),
      );

      expect(
        tester.widget<Icon>(find.byIcon(Icons.add)).size,
        AppDimensions.iconLarge,
      );
    });

    testWidgets('AppIconButton ejecuta onPressed y muestra su tooltip',
        (WidgetTester tester) async {
      int taps = 0;
      await tester.pumpWidget(
        TestApp.wrap(
          AppIconButton(
            icon: Icons.close,
            tooltip: 'Cerrar',
            onPressed: () => taps++,
          ),
        ),
      );

      expect(find.byTooltip('Cerrar'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.close));

      expect(taps, 1);
    });
  });

  group('AppGap', () {
    testWidgets('el espacio vertical tiene la altura de la escala',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        TestApp.wrap(
          const Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[AppGap.vertical(AppGapSize.md)],
          ),
        ),
      );

      expect(tester.getSize(find.byType(AppGap)).height, AppSpacing.md);
    });

    testWidgets('el espacio horizontal tiene el ancho de la escala',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        TestApp.wrap(
          const Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[AppGap.horizontal(AppGapSize.sm)],
          ),
        ),
      );

      expect(tester.getSize(find.byType(AppGap)).width, AppSpacing.sm);
    });
  });

  group('AppStateMessage', () {
    testWidgets('muestra el título y el mensaje', (WidgetTester tester) async {
      await tester.pumpWidget(
        TestApp.wrap(
          const AppStateMessage(title: 'Sin datos', message: 'Vuelve luego'),
        ),
      );

      expect(find.text('Sin datos'), findsOneWidget);
      expect(find.text('Vuelve luego'), findsOneWidget);
    });
  });

  group('Foundations', () {
    test('AppLayout.gap traduce cada tamaño a su token', () {
      expect(AppLayout.gap(AppGapSize.xs), AppSpacing.xs);
      expect(AppLayout.gap(AppGapSize.md), AppSpacing.md);
      expect(AppLayout.gap(AppGapSize.xxl), AppSpacing.xxl);
    });

    test('AppShapes usa los radios de los tokens', () {
      expect(AppShapes.card.topLeft.x, AppRadius.lg);
      expect(AppShapes.button.topLeft.x, AppRadius.md);
      expect(AppShapes.pill.topLeft.x, AppRadius.pill);
    });

    test('AppDimensions traduce los tamaños de los tokens', () {
      expect(AppDimensions.iconMedium, AppSizes.iconMd);
      expect(AppDimensions.buttonHeightMedium, AppSizes.buttonHeightMd);
      expect(AppDimensions.avatarLarge, AppSizes.avatarLg);
    });
  });
}
