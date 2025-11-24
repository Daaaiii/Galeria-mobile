class Foto {
  final int id;
  final int albumId;
  final String title;
  final String url;
  final String thumbnailUrl;

  Foto({
    required this.id,
    required this.albumId,
    required this.title,
    required this.url,
    required this.thumbnailUrl,
  });

  factory Foto.fromJson(Map<String, dynamic> json) {
    // Substituir URLs do placeholder por Picsum Photos pq o Via Placeholder não está funcionando
    final int fotoId = json['id'];
    
    return Foto(
      id: json['id'],
      albumId: json['albumId'],
      title: json['title'],
      // Usar Picsum com ID único para cada foto
      url: 'https://picsum.photos/600/600?random=$fotoId',
      thumbnailUrl: 'https://picsum.photos/150/150?random=$fotoId',
    );
  }
}