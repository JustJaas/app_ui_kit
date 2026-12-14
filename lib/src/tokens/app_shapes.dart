import 'package:app_ui_kit/src/foundations/app_radius.dart';
import 'package:flutter/widgets.dart';

/// Formas (bordes redondeados) de cada tipo de componente. Traduce los tokens
/// de `AppRadius`.
class AppShapes {
  /// Bordes de un botón.
  static const BorderRadius button = BorderRadius.all(
    Radius.circular(AppRadius.md),
  );

  /// Bordes de un campo de texto.
  static const BorderRadius field = BorderRadius.all(
    Radius.circular(AppRadius.md),
  );

  /// Bordes de un banner.
  static const BorderRadius banner = BorderRadius.all(
    Radius.circular(AppRadius.md),
  );

  /// Bordes de una tarjeta.
  static const BorderRadius card = BorderRadius.all(
    Radius.circular(AppRadius.lg),
  );

  /// Bordes totalmente redondeados (chips y badges).
  static const BorderRadius pill = BorderRadius.all(
    Radius.circular(AppRadius.pill),
  );
}
