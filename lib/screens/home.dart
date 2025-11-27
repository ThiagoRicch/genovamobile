import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; 

import 'abrir_chamado.dart';
import 'chat.dart';
import 'historico_chamados.dart';
import 'fale_conosco.dart';
import 'profile.dart';
import 'denuncias.dart'; // Certifique-se de ter essa tela criada

class HomeScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;
  final String userId;

  const HomeScreen({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
    required this.userId,
  });

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const HomeContent(),
      ChatScreen(userId: widget.userId),
      AbrirChamadoScreen(userId: widget.userId),
      ProfileScreen(userId: widget.userId),
    ];
  }

  void _onItemTapped(int index) {
    if (index < 4) {
      setState(() => _selectedIndex = index);
    } else {
      switch (index) {
        case 4:
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const HistoricoChamadosScreen()),
          );
          break;
        case 5:
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => FaleConoscoScreen(userId: widget.userId)),
          );
          break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _selectedIndex == 0
          ? AppBar(
              title: const Text('Início'),
              automaticallyImplyLeading: false,
            )
          : null,
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'GenovaIA'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: 'Abrir Chamado'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Histórico Chamados'),
          BottomNavigationBarItem(icon: Icon(Icons.contact_mail), label: 'Fale Conosco'),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: PageView(
                children: [
                  Image.asset('assets/slide1_mobile.png', fit: BoxFit.cover),
                  Image.asset('assets/slide2_mobile.png', fit: BoxFit.cover),
                  Image.asset('assets/slide3_mobile.png', fit: BoxFit.cover),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          SvgPicture.asset('assets/cerebro.svg', height: 60),
                          const SizedBox(height: 8),
                          const Text(
                            'A GenovaIA está comprometida com a excelência no atendimento. Todos os chamados são analisados com precisão técnica, respondendo dúvidas de forma ágil, clara e objetiva.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          SvgPicture.asset('assets/cerebro2.svg', height: 60),
                          const SizedBox(height: 8),
                          const Text(
                            'Cada solicitação registrada é tratada com prioridade técnica, garantindo suporte contínuo e assertivo em todas as etapas do atendimento.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          SvgPicture.asset('assets/bot.svg', height: 60),
                          const SizedBox(height: 8),
                          const Text(
                            'A GenovaIA atua com foco em agilidade e precisão técnica, avaliando todas as dúvidas e chamados cuidadosamente para oferecer respostas eficazes.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'A GenovaIA organiza os atendimentos por nível de prioridade para garantir que cada caso receba o suporte adequado e no tempo certo.',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Card(
                    color: Colors.blue.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        '🟦 Prioridade Não Urgente: Chamados simples e sem impacto imediato no sistema.',
                        style: TextStyle(
                          color: Colors.blue.shade800,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    color: Colors.orange.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        '🟧 Prioridade Pouco Urgente: Solicitações que precisam de atenção, mas sem interrupção crítica.',
                        style: TextStyle(
                          color: Colors.orange.shade800,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    color: Colors.red.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        '🟥 Prioridade Urgente: Problemas que exigem ação imediata para restaurar o funcionamento.',
                        style: TextStyle(
                          color: Colors.red.shade800,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
