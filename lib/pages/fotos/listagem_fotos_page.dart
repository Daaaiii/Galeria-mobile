import 'package:flutter/material.dart';

import '../../models/album.dart';
import '../../models/foto.dart';
import '../../services/api_service.dart';
import './foto_ampliada_page.dart';

class ListagemFotosPage extends StatefulWidget {
  final Album album;

  const ListagemFotosPage({super.key, required this.album});

  @override
  State<ListagemFotosPage> createState() => _ListagemFotosPageState();
}

class _ListagemFotosPageState extends State<ListagemFotosPage> {
  late Future<List<Foto>> _fotosFuture;

  @override
  void initState() {
    super.initState();
    _fotosFuture = ApiService.getFotosPorAlbum(widget.album.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.album.title),
      ),
      body: FutureBuilder<List<Foto>>(
        future: _fotosFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          }

          final fotos = snapshot.data!;
          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: fotos.length,
            itemBuilder: (context, index) {
              final foto = fotos[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FotoAmpliadaPage(
                        fotos: fotos,
                        indiceInicial: index,
                      ),
                    ),
                  );
                },
                child: Image.network(
                  foto.thumbnailUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return const Center(child: CircularProgressIndicator());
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