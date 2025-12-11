// lib/pages/home_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_text/providers/text_provider.dart';
import 'package:app_text/widgets/control_panel.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ahora usamos un Consumer aquí para poder cambiar el color de fondo
    // de toda la pantalla (Scaffold).
    return Consumer<TextProvider>(
      builder: (context, textProvider, child) {
        return Scaffold(
          // El color de fondo ahora es dinámico
          backgroundColor: textProvider.backgroundColor,
          appBar: AppBar(
            title: const Text('Text Styler'),
            centerTitle: true,
            // Cambiamos el color de fondo del AppBar para que combine
            backgroundColor: textProvider.controlPanelColor,
            elevation: 0,
          ),
          body: Column(
            children: [
              Expanded(
                // No necesitamos otro Consumer aquí, ya que el de arriba nos da acceso
                // a 'textProvider'.
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    maxLines: null,
                    expands: true,
                    textAlign: textProvider.textAlign,
                    style: TextStyle(
                      // El color del texto ahora viene del provider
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
              // El contenedor del nombre también necesita usar el color del provider
              Container(
                color: textProvider.controlPanelColor,
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                width: double.infinity, // Ocupa todo el ancho
                child: Text(
                  'Hecho por Brandon Gomez',
                  textAlign: TextAlign.center, // Centramos el texto
                  style: TextStyle(
                    fontSize: 12,
                    // El color del texto también es dinámico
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