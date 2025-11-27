import 'package:flutter/material.dart';
import '../services/supabase_service.dart';

class EditarDenunciaScreen extends StatefulWidget {
  final Map<String, dynamic> denuncia;

  const EditarDenunciaScreen({super.key, required this.denuncia});

  @override
  _EditarDenunciaScreenState createState() => _EditarDenunciaScreenState();
}

class _EditarDenunciaScreenState extends State<EditarDenunciaScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _descricaoController;
  String? _categoriaValue;
  bool _loading = false;

  final List<Map<String, String>> _categorias = [
    {'value': 'Racismo', 'label': 'Racismo'},
    {'value': 'Xenofobia', 'label': 'Xenofobia'},
    {'value': 'Gordofobia', 'label': 'Gordofobia'},
    {'value': 'LGBTfobia', 'label': 'LGBTfobia'},
    {'value': 'Assédio Moral', 'label': 'Assédio Moral'},
    {'value': 'Assédio Sexual', 'label': 'Assédio Sexual'},
    {'value': 'Outros', 'label': 'Outros'},
  ];

  @override
  void initState() {
    super.initState();
    _descricaoController =
        TextEditingController(text: widget.denuncia['descricao_denuncias'] ?? '');
    _categoriaValue = widget.denuncia['categoria_denuncias'];
  }

  @override
  void dispose() {
    _descricaoController.dispose();
    super.dispose();
  }

  Future<void> _salvarEdicao() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    try {
      await SupabaseService.updateDenuncia(
        id: widget.denuncia['id'],
        descricao: _descricaoController.text.trim(),
        categoria: _categoriaValue!,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Denúncia atualizada com sucesso!')),
      );
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao atualizar denúncia: $e')),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Editar Denúncia')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _descricaoController,
                maxLines: 5,
                decoration: InputDecoration(
                  labelText: 'Descrição da denúncia',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Informe a descrição.' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _categoriaValue,
                decoration: InputDecoration(
                  labelText: 'Categoria',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                items: _categorias
                    .map((c) => DropdownMenuItem<String>(
                          value: c['value'],
                          child: Text(c['label']!),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => _categoriaValue = value),
                validator: (value) =>
                    value == null ? 'Selecione uma categoria.' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _loading ? null : _salvarEdicao,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: _loading
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text('Salvar Alterações'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
