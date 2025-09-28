import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_text/viewmodel/text_provider.dart';
import 'package:app_text/view/widgets/control_panel.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TextProvider>(
      builder: (context, textProvider, child) {
        return Scaffold(
          backgroundColor: textProvider.backgroundColor,
          appBar: AppBar(
            title: const Text('Text Styler'),
            centerTitle: true,
            backgroundColor: textProvider.controlPanelColor,
            elevation: 0,
          ),
          body: Column(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    maxLines: null,
                    expands: true,
                    textAlign: textProvider.textAlign,
                    style: TextStyle(
                      color: textProvider.textColor,
                      fontSize: textProvider.fontSize,
                      fontWeight: textProvider.isBold
                          ? FontWeight.bold
                          : FontWeight.normal,
                      fontStyle: textProvider.isItalic
                          ? FontStyle.italic
                          : FontStyle.normal,
                      decoration: textProvider.isUnderlined
                          ? TextDecoration.underline
                          : TextDecoration.none,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Escribe algo aquí...',
                      hintStyle: TextStyle(color: textProvider.textColor.withOpacity(0.5)),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              const ControlPanel(),
              Container(
                color: textProvider.controlPanelColor,
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                width: double.infinity, // Ocupa todo el ancho
                child: Text(
                  'Hecho por Brandon Gomez',
                  textAlign: TextAlign.center, 
                  style: TextStyle(
                    fontSize: 12,
                    color: textProvider.textColor.withOpacity(0.7),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}