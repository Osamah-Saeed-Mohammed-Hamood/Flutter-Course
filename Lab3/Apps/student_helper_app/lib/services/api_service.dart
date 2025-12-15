import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  // GET: جلب قائمة المنشورات
  static Future<List<Post>> getPosts() async {
    final uri = Uri.parse('$_baseUrl/posts');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body) as List;
      return data.map((item) => Post.fromJson(item)).toList();
    } else {
      throw Exception('فشل في جلب البيانات من السيرفر');
    }
  }

  // POST: إنشاء منشور جديد (تجريبي)
  static Future<Post> createPost({
    required String title,
    required String body,
  }) async {
    final uri = Uri.parse('$_baseUrl/posts');
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode({
        'title': title,
        'body': body,
        'userId': 1,
      }),
    );

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return Post.fromJson(data);
    } else {
      throw Exception('فشل في إنشاء المنشور');
    }
  }
}
