import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// Corregido:
import 'package:app_text/pages/home_page.dart';
import 'package:app_text/providers/text_provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Usamos ChangeNotifierProvider para hacer que nuestro TextProvider
    // esté disponible en toda la aplicación.
    return ChangeNotifierProvider(
      create: (context) => TextProvider(),
      child: MaterialApp(
        title: 'Text Styler',
        debugShowCheckedModeBanner: false, // Opcional: quita la cinta de "Debug"
        theme: ThemeData(
          primarySwatch: Colors.blue,
          brightness: Brightness.light, // Tema claro por defecto
        ),
        home: HomePage(), // Nuestra pantalla principal
      ),
    );
  }
}