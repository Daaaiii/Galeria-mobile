import 'package:flutter/material.dart';

import '../../models/album.dart';
import '../../services/api_service.dart';
import '../fotos/listagem_fotos_page.dart';

class ListagemTodosAlbunsPage extends StatefulWidget {
  const ListagemTodosAlbunsPage({super.key});

  @override
  State<ListagemTodosAlbunsPage> createState() => _ListagemTodosAlbunsPageState();
}

class _ListagemTodosAlbunsPageState extends State<ListagemTodosAlbunsPage> {
  late Future<List<Album>> _albunsFuture;

  @override
  void initState() {
    super.initState();
    _albunsFuture = ApiService.getTodosAlbuns();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todos os Álbuns')),
      body: FutureBuilder<List<Album>>(
        future: _albunsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          }

          final albuns = snapshot.data!;
          return ListView.builder(
            itemCount: albuns.length,
            itemBuilder: (context, index) {
              final album = albuns[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: const Icon(Icons.photo_album, color: Colors.blue),
                  title: Text(album.title),
                  subtitle: Text('Usuário: ${album.userId}'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ListagemFotosPage(album: album),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
