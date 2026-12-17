import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider/post_provider.dart';
import 'view/postly_home.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => PostProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Postly",
      home: PostlyHome(),
    );
  }
}