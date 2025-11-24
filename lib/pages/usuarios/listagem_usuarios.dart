import 'package:flutter/material.dart';

import '../../models/usuario.dart';
import '../../services/api_service.dart';
import '../albuns/listagem_albuns_page.dart';

class ListagemUsuariosPage extends StatefulWidget {
  const ListagemUsuariosPage({super.key});

  @override
  State<ListagemUsuariosPage> createState() => _ListagemUsuariosPageState();
}

class _ListagemUsuariosPageState extends State<ListagemUsuariosPage> {
  late Future<List<Usuario>> _usuariosFuture;
  List<Usuario> _todosUsuarios = [];
  List<Usuario> _usuariosFiltrados = [];
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _carregarUsuarios();
  }

  void _carregarUsuarios() {
    _usuariosFuture = ApiService.getUsuarios();
    _usuariosFuture.then((usuarios) {
      setState(() {
        _todosUsuarios = usuarios;
        _usuariosFiltrados = usuarios;
      });
    });
  }

  void _filtrarUsuarios(String query) {
    setState(() {
      if (query.isEmpty) {
        _usuariosFiltrados = _todosUsuarios;
      } else {
        _usuariosFiltrados = _todosUsuarios
            .where((u) => u.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Usuários'),
        elevation: 2,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: _filtrarUsuarios,
              decoration: InputDecoration(
                hintText: 'Buscar usuário por nome',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Usuario>>(
              future: _usuariosFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Erro: ${snapshot.error}'));
                }

                return ListView.builder(
                  itemCount: _usuariosFiltrados.length,
                  itemBuilder: (context, index) {
                    final usuario = _usuariosFiltrados[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(usuario.name[0]),
                        ),
                        title: Text(usuario.name),
                        subtitle: Text(usuario.email),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ListagemAlbunsPage(usuario: usuario),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
