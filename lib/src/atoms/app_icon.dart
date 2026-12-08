import 'package:app_ui_kit/src/atoms/app_icon_size.dart';
import 'package:app_ui_kit/src/foundations/app_dimensions.dart';
import 'package:flutter/material.dart';

/// Ícono del sistema de diseño, con tamaños estándar.
class AppIcon extends StatelessWidget {
  /// Crea un ícono.
  const AppIcon(
    this.icon, {
    super.key,
    this.size = AppIconSize.medium,
    this.color,
  });

  /// Ícono a mostrar.
  final IconData icon;

  /// Tamaño del ícono.
  final AppIconSize size;

  /// Color del ícono. Si es `null` usa el color de íconos del tema.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final double dimension = switch (size) {
      AppIconSize.small => AppDimensions.iconSmall,
      AppIconSize.medium => AppDimensions.iconMedium,
      AppIconSize.large => AppDimensions.iconLarge,
      AppIconSize.extraLarge => AppDimensions.iconExtraLarge,
    };

    return Icon(icon, size: dimension, color: color);
  }
}
