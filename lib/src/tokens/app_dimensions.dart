import 'package:app_ui_kit/src/foundations/app_sizes.dart';

/// Medidas fijas de los componentes. Traduce los tokens de `AppSizes` y agrega
/// otras medidas que son decisiones de diseño (grosores, ancho máximo...).
class AppDimensions {
  /// Ícono pequeño.
  static const double iconSmall = AppSizes.iconSm;

  /// Ícono mediano.
  static const double iconMedium = AppSizes.iconMd;

  /// Ícono grande.
  static const double iconLarge = AppSizes.iconLg;

  /// Ícono extra grande (estados vacío y error).
  static const double iconExtraLarge = AppSizes.iconXl;

  /// Alto de un botón pequeño.
  static const double buttonHeightSmall = AppSizes.buttonHeightSm;

  /// Alto de un botón mediano.
  static const double buttonHeightMedium = AppSizes.buttonHeightMd;

  /// Alto de un botón grande.
  static const double buttonHeightLarge = AppSizes.buttonHeightLg;

  /// Diámetro de un loader pequeño.
  static const double loaderSmall = AppSizes.loaderSm;

  /// Diámetro de un loader mediano.
  static const double loaderMedium = AppSizes.loaderMd;

  /// Diámetro de un loader grande.
  static const double loaderLarge = AppSizes.loaderLg;

  /// Grosor de la línea de un loader pequeño.
  static const double loaderStrokeSmall = 2;

  /// Grosor de la línea de un loader mediano.
  static const double loaderStrokeMedium = 3;

  /// Grosor de la línea de un loader grande.
  static const double loaderStrokeLarge = 4;

  /// Diámetro de un avatar pequeño.
  static const double avatarSmall = AppSizes.avatarSm;

  /// Diámetro de un avatar mediano.
  static const double avatarMedium = AppSizes.avatarMd;

  /// Diámetro de un avatar grande.
  static const double avatarLarge = AppSizes.avatarLg;

  /// Grosor de un borde normal.
  static const double borderWidth = 1;

  /// Grosor del borde de un campo enfocado o con error.
  static const double focusedBorderWidth = 2;

  /// Sombra de una tarjeta elevada.
  static const double cardElevation = 1;

  /// Ancho máximo de un formulario en pantallas grandes.
  static const double formMaxWidth = 480;
}
