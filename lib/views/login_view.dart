import 'package:e301_login/providers/auth_provider.dart';
import 'package:e301_login/providers/login_form_provider.dart';
import 'package:e301_login/router/router.dart';
import 'package:e301_login/ui/buttons/custom_outlined_button.dart';
import 'package:e301_login/ui/buttons/link_text.dart';
import 'package:e301_login/ui/inputs/custom_inputs.dart';
import 'package:email_validator/email_validator.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final outhProvider = Provider.of<AuthProvider>(context);
    return ChangeNotifierProvider(
      create: (context) => LoginFormProvider(),
      child: Builder(
        builder: (context) {
          final loginFormProvider = Provider.of<LoginFormProvider>(
            context,
            listen: false,
          );
          return Container(
            margin: const EdgeInsets.only(top: 60),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            color: Colors
                .transparent, // Transparente para usar el fondo chocolate del layout
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 370),
                child: Form(
                  autovalidateMode: AutovalidateMode.always,
                  key: loginFormProvider.formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        validator: (value) {
                          if (!EmailValidator.validate(value ?? '')) {
                            return "Correo electrónico no válido";
                          }
                          return null;
                        },
                        onChanged: (value) => loginFormProvider.email = value,
                        style: const TextStyle(color: Colors.white),
                        decoration: CustomInputs.loginInputDecoration(
                          hint: "Email",
                          label: "Correo electrónico",
                          icon: Icons.email_outlined,
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        onChanged: (value) =>
                            loginFormProvider.password = value,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Ingrese su contraseña";
                          }
                          if (value.length < 6) {
                            return "La contraseña debe ser de al menos 6 caracteres";
                          }
                          return null;
                        },
                        style: const TextStyle(color: Colors.white),
                        obscureText: true,
                        decoration: CustomInputs.loginInputDecoration(
                          hint: "*******",
                          label: "Contraseña",
                          icon: Icons.lock_outline,
                        ),
                      ),
                      const SizedBox(height: 30),
                      CustomOutlinedButton(
                        onPressed: () {
                          final isValid = loginFormProvider.validateForm();
                          if (isValid) {
                            outhProvider.login(
                              loginFormProvider.email,
                              loginFormProvider.password,
                            );
                          }
                        },
                        text: "Iniciar sesión",
                        color: const Color(0xFFD97706), // Botón dorado/ámbar
                        isFilled: true,
                      ),
                      const SizedBox(height: 20),
                      LinkText(
                        texto: "Crear Cuenta Nueva",
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            Flurorouter.registerRoute,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
