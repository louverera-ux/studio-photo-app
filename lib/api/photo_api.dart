import 'dart:convert';
import 'package:http/http.dart' as http;

class PhotoApi {
  Future<List<dynamic>> getPhotos() async {
    final response = await http.get(
      Uri.parse(
        "https://gist.githubusercontent.com/louverera-ux/287840e7dfbbf2e19a3c02f43f5bbcd4/raw/311c17c031c32e64851c35155056220dc7135d02/studio_photo.json",
      ),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal mengambil data");
    }
  }
}