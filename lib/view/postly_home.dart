import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/post_provider.dart';
import '../view/post_detail.dart';

class PostlyHome extends StatefulWidget {
  const PostlyHome({super.key});

  @override
  State<PostlyHome> createState() => _PostlyHomeState();
}

class _PostlyHomeState extends State<PostlyHome> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PostProvider>().getPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF5F9),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Postly ✨", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF7B4B94))),
              Text("Daily posts for you", style: TextStyle(fontSize: 16, color: Colors.grey)),
              SizedBox(height: 20),
              Expanded(
                child: Consumer<PostProvider>(
                  builder: (context, provider, child) {
                    if (provider.isLoading) {
                      return Center(child: CircularProgressIndicator(color: Color(0xFFB983FF)));
                    }
                    if (provider.errorMessage != null) {
                      return Center(child: Text(provider.errorMessage.toString()));
                    }
                    return ListView.builder(
                      itemCount: provider.posts.length,
                      itemBuilder: (context, index) {
                        final post = provider.posts[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => PostDetail(post: post)),
                            );
                          },
                          child: Container(
                            margin: EdgeInsets.only(bottom: 16),
                            padding: EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: [BoxShadow(color: Colors.purple.withOpacity(0.08), blurRadius: 15, offset: Offset(0, 5))],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(color: Color(0xFFF3E8FF), borderRadius: BorderRadius.circular(20)),
                                  child: Text("Post #${post['id']}", style: TextStyle(color: Color(0xFF7B4B94), fontSize: 12)),
                                ),
                                SizedBox(height: 10),
                                Text(post['title'].toString(), maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                                SizedBox(height: 8),
                                Text(post['body'].toString(), maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.grey[700], height: 1.4)),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}