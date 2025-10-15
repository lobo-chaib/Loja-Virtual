// welcome_entregadores_screen.dart

import 'package:flutter/material.dart';

class WelcomeEntregadoresScreen extends StatelessWidget {
  final String name;

  const WelcomeEntregadoresScreen({super.key, this.name = "João"}); // Default name

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3DADA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5DFDF),
        title: const Text('Painel do Entregador'),
        actions: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                TextButton(
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/', (r) => false),
                  child: const Text('Logout', style: TextStyle(color: Colors.black)),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Olá, Entregador $name! Pronto para as entregas de hoje?',
              style: const TextStyle(
                fontFamily: 'JosefinSans',
                fontSize: 32,
                color: Colors.white,
                shadows: [Shadow(offset: Offset(4, 4), blurRadius: 4, color: Colors.black26)],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Resumo do Dia',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFFc59696)),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSummaryCard('Total de Entregas', '10'),
                _buildSummaryCard('Concluídas', '4'),
                _buildSummaryCard('Pendentes', '6'),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Próximas Entregas',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFFc59696)),
            ),
            const SizedBox(height: 16),
            _buildEntregaCard(
              status: 'Pendente',
              endereco: 'Rua das Flores, 123, São Paulo, SP',
              destinatario: 'Ana Costa',
              horario: '14:00',
              statusColor: Colors.yellow.shade700,
            ),
            _buildEntregaCard(
              status: 'Concluída',
              endereco: 'Av. Central, 200, Rio de Janeiro, RJ',
              destinatario: 'Pedro Santos',
              horario: '12:30',
              statusColor: const Color(0xFF69B486),
              isConcluida: true,
            ),
            _buildEntregaCard(
              status: 'Atrasada',
              endereco: 'Rua dos Pinheiros, 300, Belo Horizonte, MG',
              destinatario: 'Maria Oliveira',
              horario: '10:00',
              statusColor: const Color(0xFFa02626),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value) {
    return Card(
      elevation: 4,
      child: Container(
        width: 110,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF69B486))),
          ],
        ),
      ),
    );
  }

  Widget _buildEntregaCard({
    required String status,
    required String endereco,
    required String destinatario,
    required String horario,
    required Color statusColor,
    bool isConcluida = false,
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(backgroundColor: statusColor, radius: 10),
                const SizedBox(width: 8),
                Text('Status: $status', style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const Divider(height: 20),
            Text.rich(
              TextSpan(children: [
                const TextSpan(text: 'Endereço: ', style: TextStyle(fontWeight: FontWeight.bold)),
                TextSpan(text: endereco),
              ]),
            ),
            Text.rich(
              TextSpan(children: [
                const TextSpan(text: 'Destinatário: ', style: TextStyle(fontWeight: FontWeight.bold)),
                TextSpan(text: destinatario),
              ]),
            ),
            Text.rich(
              TextSpan(children: [
                const TextSpan(text: 'Horário: ', style: TextStyle(fontWeight: FontWeight.bold)),
                TextSpan(text: horario),
              ]),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE0B7B5)), child: Text('Detalhes')),
                ElevatedButton(
                  onPressed: isConcluida ? null : () {},
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF69B486)),
                  child: Text('Concluir'),
                ),
                ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFa02626)), child: Text('Reportar')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}