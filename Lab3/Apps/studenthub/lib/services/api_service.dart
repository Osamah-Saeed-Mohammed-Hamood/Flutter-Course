import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

class ApiService {
  // GET Request: جلب البيانات
  Future<List<Post>> fetchPosts() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => Post.fromJson(data)).toList();
    } else {
      throw Exception('فشل تحميل البيانات');
    }
  }

  // POST Request: إرسال بيانات (مثال)
  Future<void> createPost(String title, String body) async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    final response = await http.post(
      url,
      body: jsonEncode({'title': title, 'body': body, 'userId': 1}),
      headers: {'Content-type': 'application/json; charset=UTF-8'},
    );

    if (response.statusCode == 201) {
      print("تم إرسال البيانات بنجاح: ${response.body}");
    } else {
      throw Exception('فشل الإرسال');
    }
  }
}