import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/post.dart';
import '../providers/post_provider.dart';

class DetailScreen extends StatelessWidget {
  final Post post;

  DetailScreen({required this.post});

  @override
  Widget build(BuildContext context) {
    return Consumer<PostProvider>(
      builder: (context, provider, child) {
        bool isFav = provider.isFavorite(post);

        return Scaffold(
          appBar: AppBar(
            title: Text("Detail"),
            actions: [
              // ❤️ TIM TRÊN APPBAR
              IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: Colors.red,
                ),
                onPressed: () {
                  provider.toggleFavorite(post);
                },
              )
            ],
          ),

          body: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.title,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 15),
                Divider(),
                SizedBox(height: 10),
                Text(post.body),
              ],
            ),
          ),
        );
      },
    );
  }
}