import 'package:flutter/material.dart';
import '../services/supabase_service.dart';

class EditarChamadoScreen extends StatefulWidget {
  final Map<String, dynamic> chamado;

  const EditarChamadoScreen({super.key, required this.chamado});

  @override
  _EditarChamadoScreenState createState() => _EditarChamadoScreenState();
}

class _EditarChamadoScreenState extends State<EditarChamadoScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _descricaoController;
  late TextEditingController _categoriaController;
  late TextEditingController _prioridadeController;

  @override
  void initState() {
    super.initState();
    _descricaoController = TextEditingController(text: widget.chamado['descricao']);
    _categoriaController = TextEditingController(text: widget.chamado['categoria']);
    _prioridadeController = TextEditingController(text: widget.chamado['prioridade']);
  }

  @override
  void dispose() {
    _descricaoController.dispose();
    _categoriaController.dispose();
    _prioridadeController.dispose();
    super.dispose();
  }

  Future<void> _salvarAlteracoes() async {
    if (_formKey.currentState!.validate()) {
      try {
        // Chamando o método do seu SupabaseService
        await SupabaseService.updateChamado(
          widget.chamado['id'],
          _descricaoController.text,
          _categoriaController.text,
          _prioridadeController.text,
        );

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Chamado atualizado com sucesso!')),
          );
          Navigator.pop(context, true); // Retorna 'true' para recarregar a lista
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao atualizar: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Editar Chamado')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _descricaoController,
                decoration: const InputDecoration(labelText: 'Descrição'),
                validator: (v) => v!.isEmpty ? 'Informe a descrição' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _categoriaController,
                decoration: const InputDecoration(labelText: 'Categoria'),
                validator: (v) => v!.isEmpty ? 'Informe a categoria' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _prioridadeController,
                decoration: const InputDecoration(labelText: 'Prioridade'),
                validator: (v) => v!.isEmpty ? 'Informe a prioridade' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _salvarAlteracoes,
                icon: const Icon(Icons.save),
                label: const Text('Salvar Alterações'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
