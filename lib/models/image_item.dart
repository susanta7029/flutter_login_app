import 'dart:convert';

class ImageItem {
  final String id;
  final String author;
  final int width;
  final int height;
  final String url;
  final String downloadUrl;

  const ImageItem({
    required this.id,
    required this.author,
    required this.width,
    required this.height,
    required this.url,
    required this.downloadUrl,
  });

  double get aspectRatio => height == 0 ? 1.0 : width / height;

  factory ImageItem.fromMap(Map<String, dynamic> map) {
    return ImageItem(
      id: map['id'].toString(),
      author: map['author'] ?? '',
      width: (map['width'] as num).toInt(),
      height: (map['height'] as num).toInt(),
      url: map['url'] ?? '',
      downloadUrl: map['download_url'] ?? '',
    );
  }

  static List<ImageItem> listFromJson(String jsonStr) {
    final list = json.decode(jsonStr) as List<dynamic>;
    return list.map((e) => ImageItem.fromMap(e as Map<String, dynamic>)).toList();
  }
}
