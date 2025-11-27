import 'package:flutter/material.dart';

class ChamadoCard extends StatelessWidget {
  final String descricao;
  final String categoria;
  final String prioridade;
  final String data;
  final VoidCallback onEdit;

  const ChamadoCard({
    super.key,
    required this.descricao,
    required this.categoria,
    required this.prioridade,
    required this.data,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Descrição: $descricao', style: const TextStyle(fontWeight: FontWeight.bold)),
            Text('Categoria: $categoria'),
            Text('Prioridade: $prioridade'),
            Text('Data: $data'),
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue),
                onPressed: onEdit,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
