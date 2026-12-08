import 'package:app_ui_kit/src/foundations/app_gap_size.dart';
import 'package:app_ui_kit/src/foundations/app_layout.dart';
import 'package:flutter/widgets.dart';

/// Espacio vacío con un tamaño de la escala de espaciado. Sustituye a los
/// `SizedBox` con números sueltos.
///
/// ```dart
/// Column(children: <Widget>[
///   const AppText('Título'),
///   const AppGap.vertical(AppGapSize.sm),
///   const AppText('Descripción'),
/// ])
/// ```
class AppGap extends StatelessWidget {
  /// Espacio en vertical (dentro de una `Column`).
  const AppGap.vertical(this.size, {super.key}) : _axis = Axis.vertical;

  /// Espacio en horizontal (dentro de una `Row`).
  const AppGap.horizontal(this.size, {super.key}) : _axis = Axis.horizontal;

  /// Tamaño del espacio.
  final AppGapSize size;

  final Axis _axis;

  @override
  Widget build(BuildContext context) {
    final double value = AppLayout.gap(size);

    return _axis == Axis.vertical
        ? SizedBox(height: value)
        : SizedBox(width: value);
  }
}
