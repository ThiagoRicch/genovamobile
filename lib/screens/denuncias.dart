import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../services/supabase_service.dart';
import 'historico_denuncias.dart'; // 👈 novo import

class DenunciasScreen extends StatefulWidget {
  final String userId; // UUID do usuário logado

  const DenunciasScreen({super.key, required this.userId});

  @override
  _DenunciasScreenState createState() => _DenunciasScreenState();
}

class _DenunciasScreenState extends State<DenunciasScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _descricaoController = TextEditingController();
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
  void dispose() {
    _descricaoController.dispose();
    super.dispose();
  }

  Future<void> _enviarDenuncia() async {
    if (!_formKey.currentState!.validate()) return;
    if (_categoriaValue == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecione a gravidade do caso.')),
      );
      return;
    }

    setState(() => _loading = true);
    try {
      await SupabaseService.addDenuncia(
        userId: widget.userId,
        descricao: _descricaoController.text.trim(),
        categoria: _categoriaValue!,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Denúncia enviada com sucesso!')),
      );

      _descricaoController.clear();
      setState(() => _categoriaValue = null);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao enviar denúncia: $e')),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _abrirHistorico() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => HistoricoDenunciasScreen(userId: widget.userId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fazer Denúncia')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Imagem (SVG/PNG)
            SizedBox(
              height: 160,
              child: SvgPicture.asset(
                'assets/denunciar.svg',
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 20),

            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _descricaoController,
                    maxLines: 5,
                    decoration: InputDecoration(
                      labelText: 'Escreva sua denúncia',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Informe a denúncia.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  DropdownButtonFormField<String>(
                    value: _categoriaValue,
                    decoration: InputDecoration(
                      labelText: 'Selecione a gravidade do caso',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    items: _categorias
                        .map(
                          (c) => DropdownMenuItem<String>(
                            value: c['value'],
                            child: Text(c['label']!),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() => _categoriaValue = value);
                    },
                    validator: (value) =>
                        value == null ? 'Selecione uma categoria.' : null,
                  ),
                  const SizedBox(height: 24),

                  ElevatedButton(
                    onPressed: _loading ? null : _enviarDenuncia,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: _loading
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text(
                            'Enviar',
                            style: TextStyle(fontSize: 16),
                          ),
                  ),
                  const SizedBox(height: 12),

                  // 👇 Novo botão
                  TextButton(
                    onPressed: _abrirHistorico,
                    child: const Text(
                      'Ver histórico de denúncias',
                      style: TextStyle(color: Colors.blue, fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
