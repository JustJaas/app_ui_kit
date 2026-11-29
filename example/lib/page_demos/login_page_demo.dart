import 'package:app_ui_kit/app_ui_kit.dart';
import 'package:app_ui_kit_showcase/widgets/variation_menu.dart';
import 'package:flutter/material.dart';

class LoginPageDemo extends StatefulWidget {
  const LoginPageDemo({super.key});

  @override
  State<LoginPageDemo> createState() => _LoginPageDemoState();
}

class _LoginPageDemoState extends State<LoginPageDemo> {
  static const List<String> _variations = <String>[
    'Normal',
    'Errores de validación',
    'Enviando',
    'Error del servidor',
  ];

  int _variation = 0;

  @override
  Widget build(BuildContext context) {
    final bool hasValidationErrors = _variation == 1;

    return AppLoginPage(
      title: 'Bienvenido de nuevo',
      description: 'Inicia sesión para ver tus pedidos y tu perfil.',
      isLoading: _variation == 2,
      errorMessage: _variation == 3
          ? 'El servidor no respondió. Inténtalo de nuevo en unos minutos.'
          : null,
      emailError: hasValidationErrors ? 'Ingresa un correo válido' : null,
      passwordError:
          hasValidationErrors ? 'Debe tener al menos 8 caracteres' : null,
      secondaryLabel: 'Crear una cuenta',
      onSecondaryAction: () {},
      onSubmit: (String email, String password) {},
      actions: <Widget>[
        VariationMenu(
          labels: _variations,
          selectedIndex: _variation,
          onSelected: (int value) => setState(() => _variation = value),
        ),
      ],
    );
  }
}
