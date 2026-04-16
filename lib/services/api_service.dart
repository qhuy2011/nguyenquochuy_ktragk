import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class ApiService {
  Future<List<Post>> fetchPosts() async {
    final response = await http.get(
      Uri.parse("https://dummyjson.com/posts"),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List posts = data['posts'];

      // 👉 dùng factory ở đây
      return posts.map<Post>((e) => Post.fromJson(e)).toList();
    } else {
      throw Exception("Lỗi API");
    }
  }
}