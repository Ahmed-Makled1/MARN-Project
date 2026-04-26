import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:crypto/crypto.dart';

Future<File> urlToFileCached(String imageUrl) async {
  if (imageUrl.isEmpty) {
    throw Exception("Empty image url");
  }

  final uri = Uri.tryParse(imageUrl);

  if (uri == null || !uri.hasAbsolutePath) {
    return File(imageUrl);
  }

  final tempDir = await getTemporaryDirectory();
  final fileName = md5.convert(utf8.encode(imageUrl)).toString();
  final file = File('${tempDir.path}/$fileName.jpg');

  if (await file.exists()) {
    return file;
  }

  final response = await http.get(uri);

  if (response.statusCode == 200) {
    await file.writeAsBytes(response.bodyBytes);
    return file;
  } else {
    throw Exception('Failed to download image: ${response.statusCode}');
  }
}
