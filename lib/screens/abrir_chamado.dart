import 'package:flutter/material.dart';
import '../services/supabase_service.dart'; // Certifique-se de que este caminho está correto

class AbrirChamadoScreen extends StatefulWidget {
  final String userId;
  const AbrirChamadoScreen({super.key, required this.userId});

  @override
  _AbrirChamadoScreenState createState() => _AbrirChamadoScreenState();
}

class _AbrirChamadoScreenState extends State<AbrirChamadoScreen> {
  // Chave para identificar e validar o formulário
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _descricaoController = TextEditingController();

  String _categoria = 'Hardware';
  String _prioridade = 'Não Urgente';

  // Estado para controlar o carregamento
  bool _isLoading = false;

  final List<String> _categorias = [
    'Hardware',
    'Software',
    'Rede/Internet',
    'Segurança da Informação',
    'Acesso/Usuario',
    'Outros'
  ];
  final List<String> _prioridades = [
    'Não Urgente', // Alterado para corresponder ao valor inicial
    'Pouco Urgente',
    'Urgente',
  ];

  @override
  void dispose() {
    _descricaoController.dispose();
    super.dispose();
  }

  void _abrirChamado() async {
    // 1. Valida o formulário
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // 2. Inicia o carregamento
    setState(() {
      _isLoading = true;
    });

    try {
      // 3. Tenta adicionar o chamado
      await SupabaseService.addChamado(
        widget.userId,
        _descricaoController.text,
        _categoria,
        _prioridade,
      );

      // 4. Sucesso: Limpa o campo e mostra SnackBar
      _descricaoController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✅ Chamado registrado com sucesso!')),
      );
    } catch (e) {
      // 5. Erro: Mostra mensagem de erro
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Erro ao registrar chamado: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      // 6. Finaliza o carregamento, independentemente do resultado
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Abrir Chamado')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          // Envolve tudo em um Form
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // *** 1. Campo de Descrição (TextFormField para validação) ***
                TextFormField(
                  controller: _descricaoController,
                  maxLines: 5,
                  decoration: const InputDecoration(
                    labelText: 'Descreva o problema em detalhes *',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'A descrição não pode ser vazia.';
                    }
                    if (value.length < 10) {
                      return 'Mínimo de 10 caracteres para a descrição.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // *** 2. Dropdown de Categoria ***
                DropdownButtonFormField<String>(
                  value: _categoria,
                  decoration: const InputDecoration(
                    labelText: 'Categoria *',
                    border: OutlineInputBorder(),
                  ),
                  items: _categorias
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _categoria = value);
                    }
                  },
                ),
                const SizedBox(height: 20),

                // *** 3. Dropdown de Prioridade ***
                DropdownButtonFormField<String>(
                  value: _prioridade,
                  decoration: const InputDecoration(
                    labelText: 'Prioridade *',
                    border: OutlineInputBorder(),
                  ),
                  // Use os valores da lista _prioridades
                  items: _prioridades
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _prioridade = value);
                    }
                  },
                ),
                const SizedBox(height: 32),

                // *** 4. Botão de Registro (com indicador de loading) ***
                ElevatedButton(
                  // Desabilita o botão se estiver carregando
                  onPressed: _isLoading ? null : _abrirChamado,
                  style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50)),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 3,
                          ),
                        )
                      : const Text(
                          'REGISTRAR CHAMADO',
                          style: TextStyle(fontSize: 16),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}