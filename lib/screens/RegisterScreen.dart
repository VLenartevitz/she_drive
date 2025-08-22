import 'package:flutter/material.dart';
import 'package:she_drive/screens/HomeScreen.dart';

import '../widgets/CustomButton.dart';
import '../widgets/CustomTextField.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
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
                "Crie sua conta",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: _nameController,
                hint: "Nome Completo",
              ),
              const SizedBox(height: 12),
              CustomTextField(controller: _emailController, hint: "Email"),
              const SizedBox(height: 12),
              CustomTextField(controller: _phoneController, hint: "Telefone"),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _passwordController,
                hint: "Senha",
                obscureText: true,
              ),
              CustomButton(
                text: "Cadastrar",
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomeScreen(),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // CustomButton(
              //   text: "Cadastrar com o Google",
              //   color: Colors.grey[200],
              //   textColor: Colors.black,
              //   onPressed: () {},
              // ),
              const Spacer(),
              Center(child: Text("Já tenho uma conta")),
            ],
          ),
        ),
      ),
    );
  }
}
