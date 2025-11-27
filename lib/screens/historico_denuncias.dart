import 'package:flutter/material.dart';
import '../services/supabase_service.dart';
import 'editar_denuncia.dart';

class HistoricoDenunciasScreen extends StatefulWidget {
  final String userId;

  const HistoricoDenunciasScreen({super.key, required this.userId});

  @override
  _HistoricoDenunciasScreenState createState() => _HistoricoDenunciasScreenState();
}

class _HistoricoDenunciasScreenState extends State<HistoricoDenunciasScreen> {
  List<Map<String, dynamic>> denuncias = [];

  @override
  void initState() {
    super.initState();
    _loadDenuncias();
  }

  Future<void> _loadDenuncias() async {
    final data = await SupabaseService.getDenuncias(widget.userId);
    setState(() => denuncias = data);
  }

  Future<void> _editarDenuncia(Map<String, dynamic> denuncia) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditarDenunciaScreen(denuncia: denuncia),
      ),
    );

    if (result == true) {
      _loadDenuncias(); // Atualiza a lista após edição
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Histórico de Denúncias')),
      body: denuncias.isEmpty
          ? const Center(child: Text('Nenhuma denúncia registrada ainda.'))
          : RefreshIndicator(
              onRefresh: _loadDenuncias,
              child: ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: denuncias.length,
                itemBuilder: (_, index) {
                  final denuncia = denuncias[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      title: Text(
                        denuncia['descricao_denuncias'] ?? '',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text('Categoria: ${denuncia['categoria_denuncias'] ?? ''}'),
                          const SizedBox(height: 2),
                          Text(
                            'Data: ${denuncia['data_denuncias'] ?? ''}',
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => _editarDenuncia(denuncia),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
