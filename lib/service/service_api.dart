import 'dart:io';

import 'package:camera/camera.dart';
import 'package:http/http.dart' as http;

class ApiService {
  String imageUrl =
      "https://serverless.roboflow.com/my-first-project-wiyoz/5?format=image&api_key=ExePW7KXBMy2JYpyPAFg&labels=true";

  Future<XFile?> processImage(String base64Body) async {
    final url = Uri.parse(imageUrl);
    final response = await http.post(
      url,
      body: base64Body,
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded', // or as your API requires
      },
    );

    if (response.statusCode == 200 &&
        response.headers['content-type'] == 'image/jpeg') {
      // Save response bytes to a temporary file
      final tempDir = Directory.systemTemp;
      final file = await File('${tempDir.path}/processed.jpg').writeAsBytes(response.bodyBytes);
      return XFile(file.path);
    } else {
      print('Failed to load image');
      return null;
    }
  }
}
