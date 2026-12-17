import 'package:flutter/material.dart';

class PostDetail extends StatelessWidget {
  final dynamic post;
  const PostDetail({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF5F9),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Color(0xFF7B4B94)),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(color: Color(0xFFF3E8FF), borderRadius: BorderRadius.circular(20)),
                child: Text("Post #${post['id']}", style: TextStyle(color: Color(0xFF7B4B94))),
              ),
              SizedBox(height: 16),
              Text(post['title'].toString(), style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, height: 1.3)),
              SizedBox(height: 16),
              Text(post['body'].toString(), style: TextStyle(fontSize: 16, color: Colors.grey[700], height: 1.6)),
            ],
          ),
        ),
      ),
    );
  }
}