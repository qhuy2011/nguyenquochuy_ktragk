import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/api_service.dart';

class PostProvider extends ChangeNotifier {
  List<Post> posts = [];
  List<Post> favorites = [];
  bool isLoading = false;

  final ApiService api = ApiService();

  Future<void> loadPosts() async {
    isLoading = true;
    notifyListeners();

    try {
      posts = await api.fetchPosts();
    } catch (e) {
      print(e);
    }

    isLoading = false;
    notifyListeners();
  }

  // ❤️ FIX FAVORITE CHUẨN
  void toggleFavorite(Post post) {
    if (favorites.any((p) => p.id == post.id)) {
      favorites.removeWhere((p) => p.id == post.id);
    } else {
      favorites.add(post);
    }
    notifyListeners();
  }

  bool isFavorite(Post post) {
    return favorites.any((p) => p.id == post.id);
  }
}