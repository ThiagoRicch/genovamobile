import 'package:flutter/material.dart';
import '../services/supabase_service.dart';
// Certifique-se de que o caminho abaixo é o caminho correto para sua tela de login
import 'login.dart'; 

class ProfileScreen extends StatefulWidget {
  final String userId;
  const ProfileScreen({super.key, required this.userId});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Estados para gerenciar a UI
  bool _isLoading = true; // Indica se os dados estão sendo carregados
  bool _isSaving = false; // Indica se o botão Salvar está ativo
  
  // Controllers para os campos de texto
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _sobrenomeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  
  // Chave do formulário para validação
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _sobrenomeController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  // Função para carregar os dados do perfil (incluindo o email da autenticação)
  void _loadProfile() async {
    setState(() => _isLoading = true);
    try {
      final data = await SupabaseService.getUserProfile(widget.userId);
      if (data != null) {
        _nomeController.text = data['first_name'] ?? '';
        _sobrenomeController.text = data['last_name'] ?? '';
        _emailController.text = data['email'] ?? ''; 
      }
    } catch (e) {
      // Opcional: Tratar erro de carregamento
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('❌ Erro ao carregar perfil: $e'), backgroundColor: Colors.red),
      );
    }
    setState(() => _isLoading = false);
  }

  // Função para salvar as alterações do perfil e do email
  void _salvar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    
    try {
      // Esta função no SupabaseService agora atualiza tanto a tabela 'profiles' (nome/sobrenome)
      // quanto o email de autenticação (auth.users).
      await SupabaseService.updateUserProfile(
        widget.userId,
        _nomeController.text,
        _sobrenomeController.text,
        _emailController.text,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ Dados salvos com sucesso! Verifique seu novo email para confirmação.'),
          duration: Duration(seconds: 4),
        ),
      );

    } catch (e) {
       ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('❌ Erro ao salvar dados: $e'), backgroundColor: Colors.red),
      );
    } finally {
      setState(() => _isSaving = false);
    }
  }

  // Função para fazer logout e redirecionar para a tela de login
  void _logout() async {
    await SupabaseService.signOut();

    // Navega para a LoginScreen e remove todas as rotas anteriores (limpa a pilha)
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (Route<dynamic> route) => false, 
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meu Perfil')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Campo Nome
                    TextFormField(
                      controller: _nomeController,
                      decoration: const InputDecoration(
                        labelText: 'Nome', 
                        border: OutlineInputBorder()
                      ),
                      validator: (value) => value == null || value.isEmpty ? 'Nome é obrigatório.' : null,
                    ),
                    const SizedBox(height: 15),

                    // Campo Sobrenome
                    TextFormField(
                      controller: _sobrenomeController,
                      decoration: const InputDecoration(
                        labelText: 'Sobrenome',
                        border: OutlineInputBorder()
                      ),
                      validator: (value) => value == null || value.isEmpty ? 'Sobrenome é obrigatório.' : null,
                    ),
                    const SizedBox(height: 15),

                    // Campo Email (agora totalmente editável)
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress, 
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                         if (value == null || value.isEmpty) {
                            return 'O email é obrigatório.';
                          }
                          if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                            return 'Por favor, insira um email válido.';
                          }
                          return null;
                      },
                    ),
                    const SizedBox(height: 30),

                    // Botões Salvar e Sair
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            // Desabilita o botão se estiver salvando
                            onPressed: _isSaving ? null : _salvar,
                            style: ElevatedButton.styleFrom(
                                minimumSize: const Size.fromHeight(50)),
                            child: _isSaving
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                        color: Colors.white, strokeWidth: 3),
                                  )
                                : const Text('SALVAR', style: TextStyle(fontSize: 16)),
                          ),
                        ),
                        const SizedBox(width: 15),
                        
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _logout,
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                minimumSize: const Size.fromHeight(50)),
                            child: const Text('SAIR', style: TextStyle(fontSize: 16)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}