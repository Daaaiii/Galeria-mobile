
import 'package:flutter/material.dart';

import '../../models/foto.dart';

class FotoAmpliadaPage extends StatefulWidget {
  final List<Foto> fotos;
  final int indiceInicial;

  const FotoAmpliadaPage({
    super.key,
    required this.fotos,
    required this.indiceInicial,
  });

  @override
  State<FotoAmpliadaPage> createState() => _FotoAmpliadaPageState();
}

class _FotoAmpliadaPageState extends State<FotoAmpliadaPage> {
  late int _indiceAtual;

  @override
  void initState() {
    super.initState();
    _indiceAtual = widget.indiceInicial;
  }

  void _anterior() {
    if (_indiceAtual > 0) {
      setState(() => _indiceAtual--);
    }
  }

  void _proximo() {
    if (_indiceAtual < widget.fotos.length - 1) {
      setState(() => _indiceAtual++);
    }
  }

  @override
  Widget build(BuildContext context) {
    final foto = widget.fotos[_indiceAtual];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text('Foto ${_indiceAtual + 1} de ${widget.fotos.length}'),
      ),
      body: Column(
        children: [
          Expanded(
            child: InteractiveViewer(
              child: Center(
                child: Image.network(foto.url, fit: BoxFit.contain),
              ),
            ),
          ),
          Container(
            color: Colors.black87,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  foto.title,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _indiceAtual > 0 ? _anterior : null,
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Anterior'),
                    ),
                    ElevatedButton.icon(
                      onPressed: _indiceAtual < widget.fotos.length - 1 ? _proximo : null,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Próxima'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}