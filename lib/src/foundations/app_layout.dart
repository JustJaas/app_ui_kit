import 'package:app_ui_kit/src/foundations/app_gap_size.dart';
import 'package:app_ui_kit/src/tokens/app_spacing.dart';
import 'package:flutter/widgets.dart';

/// Decisiones de espaciado de los componentes, expresadas con nombres que
/// describen **para qué** sirve cada espacio. Traduce los tokens de
/// `AppSpacing`: los componentes usan esta clase, nunca los tokens directamente.
class AppLayout {
  /// Valor en píxeles del espacio indicado.
  static double gap(AppGapSize size) {
    return switch (size) {
      AppGapSize.xs => AppSpacing.xs,
      AppGapSize.sm => AppSpacing.sm,
      AppGapSize.md => AppSpacing.md,
      AppGapSize.lg => AppSpacing.lg,
      AppGapSize.xl => AppSpacing.xl,
      AppGapSize.xxl => AppSpacing.xxl,
    };
  }

  /// Margen alrededor del contenido de una pantalla.
  static const EdgeInsets screenPadding = EdgeInsets.all(AppSpacing.md);

  /// Margen alrededor del contenido de un formulario.
  static const EdgeInsets formPadding = EdgeInsets.all(AppSpacing.lg);

  /// Espacio interno de una tarjeta.
  static const EdgeInsets cardPadding = EdgeInsets.all(AppSpacing.md);

  /// Espacio interno de un banner.
  static const EdgeInsets bannerPadding = EdgeInsets.all(AppSpacing.md);

  /// Espacio interno de un badge.
  static const EdgeInsets badgePadding = EdgeInsets.symmetric(
    horizontal: AppSpacing.sm,
    vertical: AppSpacing.xs,
  );

  /// Espacio alrededor de los mensajes de estado (vacío y error).
  static const EdgeInsets statePadding = EdgeInsets.all(AppSpacing.xl);

  /// Zona de encabezado de una lista (búsqueda o filtros).
  static const EdgeInsets headerPadding = EdgeInsets.fromLTRB(
    AppSpacing.md,
    AppSpacing.sm,
    AppSpacing.md,
    AppSpacing.md,
  );

  /// Margen horizontal del cuerpo de una lista.
  static const EdgeInsets bodyPadding = EdgeInsets.symmetric(
    horizontal: AppSpacing.md,
  );

  /// Espacio al final de una lista, para que el botón flotante no tape el
  /// último elemento.
  static const EdgeInsets listEndPadding = EdgeInsets.only(
    bottom: AppSpacing.xxl,
  );

  /// Relleno horizontal de un botón pequeño.
  static const double buttonPaddingSmall = AppSpacing.md;

  /// Relleno horizontal de un botón mediano o grande.
  static const double buttonPaddingLarge = AppSpacing.lg;
}
