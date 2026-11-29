import 'package:app_ui_kit/src/atoms/app_button.dart';
import 'package:app_ui_kit/src/atoms/app_button_variant.dart';
import 'package:app_ui_kit/src/atoms/app_text_field.dart';
import 'package:app_ui_kit/src/common/app_status_type.dart';
import 'package:app_ui_kit/src/molecules/app_banner.dart';
import 'package:app_ui_kit/src/templates/app_form_template.dart';
import 'package:flutter/material.dart';

/// Página de inicio de sesión lista para usar: `AppFormTemplate` con campos de
/// correo y contraseña.
///
/// No valida ni inicia sesión: entrega lo escrito mediante [onSubmit] y
/// muestra los errores que la app le indique ([emailError], [passwordError] y
/// [errorMessage]).
class AppLoginPage extends StatefulWidget {
  /// Crea la página con el [title] y la acción [onSubmit] indicados.
  const AppLoginPage({
    super.key,
    required this.title,
    required this.onSubmit,
    this.description,
    this.appBarTitle = 'Iniciar sesión',
    this.submitLabel = 'Iniciar sesión',
    this.secondaryLabel,
    this.onSecondaryAction,
    this.isLoading = false,
    this.errorMessage,
    this.emailError,
    this.passwordError,
    this.actions,
  });

  /// Título dentro de la página.
  final String title;

  /// Se llama al pulsar el botón principal, con el correo (sin espacios
  /// sobrantes) y la contraseña escritos.
  final void Function(String email, String password) onSubmit;

  /// Texto breve bajo el título.
  final String? description;

  /// Título de la barra superior.
  final String appBarTitle;

  /// Texto del botón principal.
  final String submitLabel;

  /// Texto del botón secundario (por ejemplo, "Crear una cuenta").
  final String? secondaryLabel;

  /// Acción del botón secundario.
  final VoidCallback? onSecondaryAction;

  /// Si es `true`, el botón principal muestra un loader y los campos se
  /// deshabilitan.
  final bool isLoading;

  /// Error general (por ejemplo, del servidor), mostrado en un banner.
  final String? errorMessage;

  /// Error del campo de correo.
  final String? emailError;

  /// Error del campo de contraseña.
  final String? passwordError;

  /// Acciones al final de la barra superior.
  final List<Widget>? actions;

  @override
  State<AppLoginPage> createState() => _AppLoginPageState();
}

// El State es privado y vive junto a su widget (convención de Flutter).
class _AppLoginPageState extends State<AppLoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    widget.onSubmit(_emailController.text.trim(), _passwordController.text);
  }

  @override
  Widget build(BuildContext context) {
    final String? error = widget.errorMessage;
    final String? secondaryText = widget.secondaryLabel;
    final VoidCallback? secondaryCallback = widget.onSecondaryAction;

    return AppFormTemplate(
      appBarTitle: widget.appBarTitle,
      title: widget.title,
      description: widget.description,
      actions: widget.actions,
      banner: error == null
          ? null
          : AppBanner(message: error, type: AppStatusType.error),
      fields: <Widget>[
        AppTextField(
          controller: _emailController,
          label: 'Correo',
          hint: 'nombre@ejemplo.com',
          prefixIcon: Icons.mail_outline,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          errorText: widget.emailError,
          enabled: !widget.isLoading,
        ),
        AppTextField(
          controller: _passwordController,
          label: 'Contraseña',
          isPassword: true,
          textInputAction: TextInputAction.done,
          errorText: widget.passwordError,
          enabled: !widget.isLoading,
          onSubmitted: widget.isLoading ? null : (String value) => _submit(),
        ),
      ],
      primaryAction: AppButton(
        label: widget.submitLabel,
        isLoading: widget.isLoading,
        isExpanded: true,
        onPressed: _submit,
      ),
      secondaryAction: (secondaryText == null || secondaryCallback == null)
          ? null
          : AppButton(
              label: secondaryText,
              variant: AppButtonVariant.text,
              isExpanded: true,
              onPressed: secondaryCallback,
            ),
    );
  }
}
