import 'package:envios_online/routing/routes.dart';
import 'package:envios_online/ui/auth/login/view_model/login_viewmodel.dart';
import 'package:envios_online/ui/auth/login/widgets/titled_cards.dart';
import 'package:envios_online/ui/core/localization/applocalization.dart';
import 'package:envios_online/ui/core/themes/dimens.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.viewModel});

  final LoginViewModel viewModel;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _email = TextEditingController();

  final TextEditingController _password = TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.viewModel.login.addListener(_onResult);
    _email.addListener(_updateState);
    _password.addListener(_updateState);
  }

  void _updateState() => setState(() {});

  @override
  void didUpdateWidget(covariant LoginScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    oldWidget.viewModel.login.removeListener(_onResult);
    widget.viewModel.login.addListener(_onResult);
  }

  @override
  void dispose() {
    widget.viewModel.login.removeListener(_onResult);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Tarjetas con título
                const TitledCards(),
                const SizedBox(height: 40),

                // Campo de Email
                TextField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: 'email@example.com',
                    prefixIcon: const Icon(Icons.email_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Campo de Contraseña
                TextField(
                  controller: _password,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Password",
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Botón de login
                ListenableBuilder(
                  listenable: widget.viewModel.login,
                  builder: (context, _) {
                    final isEnabled =
                        _email.value.text.isNotEmpty &&
                        _password.value.text.isNotEmpty;

                    return SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed:
                            isEnabled
                                ? () {
                                  // widget.viewModel.login.execute((
                                  //   _email.value.text,
                                  //   _password.value.text,
                                  // ));
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        title: const Text("Login"),
                                        content: Column(
                                          children: [
                                            Text("Valores"),
                                            Text(_email.value.text),
                                            Text(_password.value.text),
                                          ],
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.of(context).pop();
                                            },
                                            child: Text("Cancelar"),
                                          ),
                                          FilledButton(
                                            onPressed: () {
                                              Navigator.of(context).pop();
                                            },
                                            child: Text("Aceptar"),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                }
                                : null,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          AppLocalization.of(context).login,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onResult() {
    if (widget.viewModel.login.completed) {
      widget.viewModel.login.clearResult();
      context.go(Routes.store);
    }

    if (widget.viewModel.login.error) {
      widget.viewModel.login.clearResult();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("data"),
          action: SnackBarAction(
            label: "label",
            onPressed:
                () => widget.viewModel.login.execute((
                  _email.text,
                  _password.text,
                )),
          ),
        ),
      );
    }
  }
}
