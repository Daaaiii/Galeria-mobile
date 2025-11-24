import 'package:flutter/material.dart';

import '../../models/album.dart';
import '../../models/usuario.dart';
import '../../services/api_service.dart';
import '../fotos/listagem_fotos_page.dart';

class ListagemAlbunsPage extends StatefulWidget {
  final Usuario usuario;

  const ListagemAlbunsPage({super.key, required this.usuario});

  @override
  State<ListagemAlbunsPage> createState() => _ListagemAlbunsPageState();
}

class _ListagemAlbunsPageState extends State<ListagemAlbunsPage> {
  late Future<List<Album>> _albunsFuture;

  @override
  void initState() {
    super.initState();
    _albunsFuture = ApiService.getAlbunsPorUsuario(widget.usuario.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Álbuns de ${widget.usuario.name}'),
      ),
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
                  leading: const Icon(Icons.photo_album, size: 40, color: Colors.blue),
                  title: Text(album.title),
                  subtitle: Text('Álbum #${album.id}'),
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