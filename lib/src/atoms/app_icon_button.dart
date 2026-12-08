import 'package:app_ui_kit/src/atoms/app_icon_size.dart';
import 'package:app_ui_kit/src/foundations/app_dimensions.dart';
import 'package:flutter/material.dart';

/// Botón que solo muestra un ícono (cerrar, limpiar, mostrar contraseña...).
///
/// Lleva siempre un [tooltip], que además es la etiqueta de accesibilidad.
class AppIconButton extends StatelessWidget {
  /// Crea un botón de ícono. Si [onPressed] es `null`, queda deshabilitado.
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.color,
    this.size = AppIconSize.medium,
  });

  /// Ícono a mostrar.
  final IconData icon;

  /// Acción al pulsar. `null` deshabilita el botón.
  final VoidCallback? onPressed;

  /// Texto de ayuda y etiqueta de accesibilidad.
  final String tooltip;

  /// Color del ícono. Si es `null` usa el color del tema.
  final Color? color;

  /// Tamaño del ícono.
  final AppIconSize size;

  @override
  Widget build(BuildContext context) {
    final double dimension = switch (size) {
      AppIconSize.small => AppDimensions.iconSmall,
      AppIconSize.medium => AppDimensions.iconMedium,
      AppIconSize.large => AppDimensions.iconLarge,
      AppIconSize.extraLarge => AppDimensions.iconExtraLarge,
    };

    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon, size: dimension, color: color),
    );
  }
}
