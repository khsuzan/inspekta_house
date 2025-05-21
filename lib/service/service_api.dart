import 'package:http/http.dart' as http;

class ApiService {
  String imageUrl =
      "https://serverless.roboflow.com/my-first-project-wiyoz/5?format=image&api_key=ExePW7KXBMy2JYpyPAFg&labels=true";

  Future<void> processImage() async {
    final url = Uri.parse(imageUrl);

    final response = await http.get(url);

    if (response.statusCode == 200 &&
        response.headers['content-type'] == 'image/jpeg') {

    } else {
      // handle error or fallback
      print('Failed to load image');
    }
  }
}
