import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_text/viewmodel/text_provider.dart';

class ControlPanel extends StatelessWidget {
  const ControlPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final textProvider = Provider.of<TextProvider>(context);
    Widget _buildPaletteButton(String theme, Color color, IconData icon) {
      return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          minimumSize: const Size(64, 64),
        ),
        onPressed: () {
          textProvider.updatePalette(theme);
        },
        child: Icon(icon, color: Colors.white),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16.0),
      color: textProvider.controlPanelColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.text_fields, color: textProvider.textColor),
              Expanded(
                child: Slider(
                  value: textProvider.fontSize,
                  min: 10.0,
                  max: 50.0,
                  divisions: 40,
                  label: textProvider.fontSize.round().toString(),
                  onChanged: (newSize) {
                    textProvider.updateFontSize(newSize);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ToggleButtons(
                isSelected: [
                  textProvider.isBold,
                  textProvider.isItalic,
                  textProvider.isUnderlined,
                ],
                onPressed: (index) {
                  if (index == 0) textProvider.toggleBold();
                  if (index == 1) textProvider.toggleItalic();
                  if (index == 2) textProvider.toggleUnderlined();
                },
                children: const [
                  Icon(Icons.format_bold),
                  Icon(Icons.format_italic),
                  Icon(Icons.format_underlined),
                ],
              ),
              ToggleButtons(
                isSelected: [
                  textProvider.textAlign == TextAlign.left,
                  textProvider.textAlign == TextAlign.center,
                  textProvider.textAlign == TextAlign.right,
                ],
                onPressed: (index) {
                  if (index == 0) textProvider.updateAlignment(TextAlign.left);
                  if (index == 1) textProvider.updateAlignment(TextAlign.center);
                  if (index == 2) textProvider.updateAlignment(TextAlign.right);
                },
                children: const [
                  Icon(Icons.format_align_left),
                  Icon(Icons.format_align_center),
                  Icon(Icons.format_align_right),
                ],
              ),
              IconButton(
                icon: Icon(Icons.refresh, color: textProvider.textColor),
                onPressed: () {
                  textProvider.resetStyles();
                },
              ),
            ],
          ),
          const Divider(height: 30, thickness: 1), 
          GridView.count(
            crossAxisCount: 3, 
            shrinkWrap: true, 
            mainAxisSpacing: 10, 
            crossAxisSpacing: 10, 
            physics: const NeverScrollableScrollPhysics(), 
            children: [
              _buildPaletteButton('light', Colors.blue, Icons.wb_sunny),
              _buildPaletteButton('dark', Colors.deepPurple, Icons.nightlight_round),
              _buildPaletteButton('sepia', Colors.brown, Icons.book),
            ],
          ),
        ],
      ),
    );
  }
}