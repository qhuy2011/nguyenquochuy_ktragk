import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/post_provider.dart';
import '../widgets/post_item.dart';
import 'favorite_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String keyword = "";

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<PostProvider>(context, listen: false).loadPosts());
  }

  Future<void> openLink(String url) async {
    final Uri uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<PostProvider>(context);

    var filtered = provider.posts
        .where((p) => p.title.toLowerCase().contains(keyword.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("🔥 Tin Tức VTV "),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purpleAccent],
            ),
          ),
        ),
      ),

      // DRAWER
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple, Colors.purple],
                ),
              ),
              accountName: Text("Quốc Huy"),
              accountEmail: Text("qhuy@gmail.com"),
              currentAccountPicture: CircleAvatar(
                backgroundImage:
                NetworkImage("https://i.pravatar.cc/150"),
              ),
            ),

            ListTile(
              leading: Icon(Icons.contact_mail),
              title: Text("Contact"),
              onTap: () => openLink("https://www.facebook.com/dinohyy04"),
            ),

            ListTile(
              leading: Icon(Icons.info),
              title: Text("About"),
              onTap: () => openLink("https://github.com/qhuy2011"),
            ),

            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Google"),
              onTap: () => openLink("https://google.com"),
            ),

            Divider(),

            ListTile(
              leading: Icon(Icons.favorite, color: Colors.red),
              title: Text("Favorite"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => FavoriteScreen()),
                );
              },
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          // SEARCH
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search news...",
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (val) => setState(() => keyword = val),
            ),
          ),

          // LIST
          Expanded(
            child: provider.isLoading
                ? Center(child: CircularProgressIndicator())
                : RefreshIndicator(
              onRefresh: provider.loadPosts,
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, i) {
                  return PostItem(post: filtered[i]);
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}