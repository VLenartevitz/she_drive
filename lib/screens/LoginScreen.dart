import 'package:flutter/material.dart';
import 'package:she_drive/screens/HomeScreen.dart';

import '../widgets/CustomButton.dart';
import '../widgets/CustomTextField.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Bem-vinda",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "Logue na sua Conta",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: _emailController,
                hint: "Email ou telefone",
              ),
              CustomTextField(
                controller: _passwordController,
                hint: "Senha",
                obscureText: true,
              ),
              const SizedBox(height: 20),
              CustomButton(
                text: "Entrar",
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                ),
              ),
              const SizedBox(height: 10),
              // CustomButton(
              //   text: "Entrar com o Google",
              //   color: Colors.grey[200]!,
              //   textColor: Colors.black,
              //   onPressed: () => Navigator.pushReplacement(
              //     context,
              //     MaterialPageRoute(builder: (context) => const HomeScreen()),
              //   ),
              // ),
              const Spacer(),
              Center(child: Text("Não tem uma conta? Registrar")),
            ],
          ),
        ),
      ),
    );
  }
}
