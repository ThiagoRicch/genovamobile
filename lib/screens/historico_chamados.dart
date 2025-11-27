import 'package:flutter/material.dart';
import '../services/supabase_service.dart';
import '../widgets/chamado_card.dart';
import 'editar_chamado.dart';

class HistoricoChamadosScreen extends StatefulWidget {
  const HistoricoChamadosScreen({super.key});

  @override
  _HistoricoChamadosScreenState createState() => _HistoricoChamadosScreenState();
}

class _HistoricoChamadosScreenState extends State<HistoricoChamadosScreen> {
  List<Map<String, dynamic>> chamados = [];

  @override
  void initState() {
    super.initState();
    _loadChamados();
  }

  void _loadChamados() async {
    final data = await SupabaseService.getChamados();
    setState(() => chamados = data);
  }

  Future<void> _editarChamado(Map<String, dynamic> chamado) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditarChamadoScreen(chamado: chamado),
      ),
    );

    if (result == true) {
      _loadChamados(); // recarrega lista se houve alteração
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Histórico de Chamados')),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: chamados.length,
        itemBuilder: (_, index) {
          final chamado = chamados[index];
          return ChamadoCard(
            descricao: chamado['descricao'] ?? '',
            categoria: chamado['categoria'] ?? '',
            prioridade: chamado['prioridade'] ?? '',
            data: chamado['data_chamado'] ?? '',
            onEdit: () => _editarChamado(chamado),
          );
        },
      ),
    );
  }
}
