import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_text/view/pages/home_page.dart';
import 'package:app_text/viewmodel/text_provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => TextProvider(),
      child: MaterialApp(
        title: 'Text Styler',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          brightness: Brightness.light,
        ),
        home: const HomePage(), 
      ),
    );
  }
}