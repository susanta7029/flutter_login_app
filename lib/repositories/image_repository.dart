import 'package:http/http.dart' as http;
import '../models/image_item.dart';

class ImageRepository {
  final http.Client _client;
  ImageRepository({http.Client? client}) : _client = client ?? http.Client();

  Future<List<ImageItem>> fetchImages({int limit = 10}) async {
    final uri = Uri.parse('https://picsum.photos/v2/list?page=1&limit=$limit');
    final res = await _client.get(uri);
    if (res.statusCode == 200) {
      return ImageItem.listFromJson(res.body);
    } else {
      throw Exception('Failed to fetch images (${res.statusCode})');
    }
  }
}
