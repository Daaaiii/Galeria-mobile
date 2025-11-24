import 'package:flutter/material.dart';

import '../../models/album.dart';
import '../../models/foto.dart';
import '../../services/api_service.dart';
import '../fotos/listagem_fotos_page.dart';

class BuscaPage extends StatefulWidget {
  const BuscaPage({super.key});

  @override
  State<BuscaPage> createState() => _BuscaPageState();
}

class _BuscaPageState extends State<BuscaPage> {
  final _searchController = TextEditingController();
  List<dynamic> _resultados = [];
  bool _isLoading = false;
  String _tipoBusca = 'albuns';

  Future<void> _buscar(String query) async {
    if (query.isEmpty) {
      setState(() => _resultados = []);
      return;
    }

    setState(() => _isLoading = true);

    try {
      if (_tipoBusca == 'albuns') {
        final albuns = await ApiService.getTodosAlbuns();
        _resultados = albuns
            .where((a) => a.title.toLowerCase().contains(query.toLowerCase()))
            .toList();
      } else {
        final fotos = await ApiService.getTodasFotos();
        _resultados = fotos
            .where((f) => f.title.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    } catch (e) {
      _resultados = [];
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buscar')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  onChanged: _buscar,
                  decoration: InputDecoration(
                    hintText: 'Buscar...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 8),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'albuns', label: Text('Álbuns')),
                    ButtonSegment(value: 'fotos', label: Text('Fotos')),
                  ],
                  selected: {_tipoBusca},
                  onSelectionChanged: (Set<String> newSelection) {
                    setState(() {
                      _tipoBusca = newSelection.first;
                      _buscar(_searchController.text);
                    });
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _resultados.isEmpty
                    ? const Center(child: Text('Nenhum resultado'))
                    : ListView.builder(
                        itemCount: _resultados.length,
                        itemBuilder: (context, index) {
                          final item = _resultados[index];
                          if (item is Album) {
                            return ListTile(
                              leading: const Icon(Icons.photo_album),
                              title: Text(item.title),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ListagemFotosPage(album: item),
                                  ),
                                );
                              },
                            );
                          } else if (item is Foto) {
                            return ListTile(
                              leading: Image.network(item.thumbnailUrl, width: 50, height: 50),
                              title: Text(item.title),
                              onTap: () {},
                            );
                          }
                          return const SizedBox();
                        },
                      ),
          ),
        ],
      ),
    );
  }
}