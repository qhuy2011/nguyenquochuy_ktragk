import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/post_provider.dart';
import '../widgets/post_item.dart';

class FavoriteScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<PostProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Yêu thích")),
      body: provider.favorites.isEmpty
          ? Center(child: Text("Chưa có bài nào"))
          : ListView.builder(
        itemCount: provider.favorites.length,
        itemBuilder: (context, i) {
          return PostItem(post: provider.favorites[i]);
        },
      ),
    );
  }
}