import 'package:flutter/material.dart';

import './busca/busca_page.dart';
import './usuarios/listagem_usuarios.dart';
import './configuracoes/configuracoes_page.dart';
import './albuns/listagem_todos_albuns_page.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const ListagemUsuariosPage(),
    const ListagemTodosAlbunsPage(),
    const BuscaPage(),
    const ConfiguracoesPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.people), label: 'Usuários'),
          NavigationDestination(icon: Icon(Icons.photo_album), label: 'Álbuns'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Buscar'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Configurações'),
        ],
      ),
    );
  }
}