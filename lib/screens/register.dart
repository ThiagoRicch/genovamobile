import 'package:flutter/material.dart';
import '../services/supabase_service.dart';
import 'login.dart'; 
import 'package:flutter/foundation.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool loading = false;

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void register() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => loading = true);

    try {
      final email = emailController.text.trim();
      final password = passwordController.text.trim();
      final firstName = firstNameController.text.trim();
      final lastName = lastNameController.text.trim();

      final response = await SupabaseService.register(
        email,
        password,
        firstName,
        lastName,
      );

      if (response.user != null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('✅ Conta criada! Redirecionando para o Login.')),
          );
          
          Navigator.pushReplacementNamed(context, '/login');
        }
      } 
    } catch (e) {
      // DEBUG CRÍTICO: Mostra a mensagem de erro completa do Supabase na tela
      String errorMessage = 'Falha ao registrar. Erro: ${e.toString()}';
      
      if (e.toString().contains('already registered')) {
          errorMessage = 'Este email já está registrado.';
      } else if (e.toString().contains('Falha na inserção do perfil')) {
          errorMessage = 'Erro interno de dados: Verifique se as colunas da tabela estão corretas.';
      } else {
           debugPrint('Erro não tratado durante o registro: $e');
      }
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMessage), backgroundColor: Colors.red, duration: const Duration(seconds: 5)),
        );
      }
    } finally {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Criar Conta')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
            elevation: 5,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Form( 
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Crie sua Conta', 
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 24),

                    TextFormField(
                      controller: firstNameController, 
                      decoration: const InputDecoration(labelText: 'Nome', border: OutlineInputBorder()),
                      validator: (value) => value!.isEmpty ? 'O nome é obrigatório.' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: lastNameController, 
                      decoration: const InputDecoration(labelText: 'Sobrenome', border: OutlineInputBorder()),
                      validator: (value) => value!.isEmpty ? 'O sobrenome é obrigatório.' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: emailController, 
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
                      validator: (value) {
                         if (value!.isEmpty) return 'O email é obrigatório.';
                         if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) return 'Email inválido.';
                         return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: passwordController, 
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Senha', border: OutlineInputBorder()),
                      validator: (value) {
                         if (value!.isEmpty) return 'A senha é obrigatória.';
                         if (value.length < 6) return 'A senha deve ter pelo menos 6 caracteres.';
                         return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: loading ? null : register, 
                      style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                      child: loading
                          ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(strokeWidth: 3, color: Colors.white),
                              )
                          : const Text('REGISTRAR', style: TextStyle(fontSize: 18)),
                    ),
                    const SizedBox(height: 20),
                    TextButton(
                      onPressed: loading ? null : () => Navigator.pushNamed(context, '/login'),
                      child: const Text('Já tem conta? Entrar'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}