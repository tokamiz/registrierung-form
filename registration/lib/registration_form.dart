import 'package:flutter/material.dart';

class RegistrationForm extends StatefulWidget {
  const RegistrationForm({super.key});

  @override
  State<RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  final _nameKey = GlobalKey<FormFieldState<String>>();
  final _emailKey = GlobalKey<FormFieldState<String>>();
  final _passwordKey = GlobalKey<FormFieldState<String>>();
  final _phoneKey = GlobalKey<FormFieldState<String>>();

  bool _checkFormValid() {
    return (_nameKey.currentState?.isValid ?? false) &&
        (_emailKey.currentState?.isValid ?? false) &&
        (_passwordKey.currentState?.isValid ?? false) &&
        (_phoneKey.currentState?.isValid ?? false);
  }

  bool _isPasswordVisible = false;
  bool _isFormValid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Registrierung')),
      body: Center(
        child: SizedBox(
          width: 400,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              onChanged: () {
                setState(() {
                  _isFormValid = _checkFormValid();
                });
              },
              child: ListView(
                children: [
                  TextFormField(
                    key: _nameKey,
                    controller: nameController,
                    decoration: InputDecoration(
                      hintText: 'Max Mustermann',
                      labelText: 'Name',
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.blueGrey,
                          width: 2,
                        ),
                      ),
                    ),
                    validator: (value) {
                      final nameRegex = RegExp(
                        r"^[\p{L}\s'-]+$",
                        unicode: true,
                      );

                      if (value == null || value.trim().isEmpty) {
                        return 'Bitte geben Sie Ihren Namen ein.';
                      } else if (!nameRegex.hasMatch(value)) {
                        return 'Der Name darf nur aus Buchstaben bestehen.';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    key: _emailKey,
                    controller: emailController,
                    decoration: InputDecoration(
                      hintText: 'deine@email.com',
                      labelText: 'E-Mail',
                      prefixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.blueGrey,
                          width: 2,
                        ),
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      final emailRegex = RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      );

                      if (value == null || value.trim().isEmpty) {
                        return 'Bitte geben Sie Ihre E-Mail-Adresse ein.';
                      } else if (!emailRegex.hasMatch(value)) {
                        return 'Bitte geben Sie eine gültige E-Mail-Adresse ein';
                      }

                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    key: _passwordKey,
                    controller: passwordController,
                    decoration: InputDecoration(
                      hintText: 'Dein Passwort',
                      labelText: 'Passwort',
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.blueGrey,
                          width: 2,
                        ),
                      ),
                    ),
                    obscureText: !_isPasswordVisible,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Bitte geben Sie Ihr Passwort ein.';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    key: _phoneKey,
                    controller: phoneController,
                    decoration: InputDecoration(
                      hintText: '017812345567',
                      labelText: 'Telefonnummer',
                      prefixIcon: Icon(Icons.phone),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.blueGrey,
                          width: 2,
                        ),
                      ),
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      final telRegex = RegExp(r'^(?:[+0][1-9])?[0-9]{10,12}$');
                      if (value == null || value.trim().isEmpty) {
                        return 'Bitte geben Sie Ihre Telefonnummer ein.';
                      } else if (!telRegex.hasMatch(value)) {
                        return 'Bitte geben Sie eine gültige Telefonnummer ein.';
                      }

                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _isFormValid
                        ? () async {
                            if (_formKey.currentState!.validate()) {
                              await showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Text('Registrierung erfolgreich!'),
                                  content: Text(
                                    'Benutzer: ${nameController.text}\nE-Mail: ${emailController.text}',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: Text('OK'),
                                    ),
                                  ],
                                ),
                              );

                              if (!mounted) return;
                              _formKey.currentState!.reset();

                              setState(() {
                                _isFormValid = false;
                                _isPasswordVisible = false;
                              });
                            }
                          }
                        : null,
                    child: Text('Registrieren'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}
