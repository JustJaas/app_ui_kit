import 'package:app_ui_kit/src/atoms/app_text_variant.dart';
import 'package:flutter/material.dart';

/// Texto del sistema de diseño. Toma su estilo de la escala tipográfica del
/// tema, así que cambia en todo el kit al cambiar `AppTypography`.
///
/// ```dart
/// AppText('Mis pedidos', variant: AppTextVariant.titleMedium)
/// ```
class AppText extends StatelessWidget {
  /// Crea un texto con el estilo [variant].
  const AppText(
    this.text, {
    super.key,
    this.variant = AppTextVariant.bodyMedium,
    this.color,
    this.maxLines,
    this.textAlign,
  });

  /// Contenido del texto.
  final String text;

  /// Estilo de la escala tipográfica.
  final AppTextVariant variant;

  /// Color del texto. Si es `null` usa el color de texto del tema.
  final Color? color;

  /// Número máximo de líneas. Al superarlo, se corta con puntos suspensivos.
  final int? maxLines;

  /// Alineación del texto.
  final TextAlign? textAlign;

  TextStyle? _style(TextTheme textTheme) {
    return switch (variant) {
      AppTextVariant.headlineLarge => textTheme.headlineLarge,
      AppTextVariant.headlineMedium => textTheme.headlineMedium,
      AppTextVariant.headlineSmall => textTheme.headlineSmall,
      AppTextVariant.titleLarge => textTheme.titleLarge,
      AppTextVariant.titleMedium => textTheme.titleMedium,
      AppTextVariant.titleSmall => textTheme.titleSmall,
      AppTextVariant.bodyLarge => textTheme.bodyLarge,
      AppTextVariant.bodyMedium => textTheme.bodyMedium,
      AppTextVariant.bodySmall => textTheme.bodySmall,
      AppTextVariant.labelLarge => textTheme.labelLarge,
      AppTextVariant.labelMedium => textTheme.labelMedium,
      AppTextVariant.labelSmall => textTheme.labelSmall,
    };
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Text(
      text,
      maxLines: maxLines,
      overflow: maxLines == null ? null : TextOverflow.ellipsis,
      textAlign: textAlign,
      style: _style(textTheme)?.copyWith(color: color),
    );
  }
}
