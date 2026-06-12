import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:notes_app/core/colors.dart';

class Toolbar extends StatelessWidget {
  QuillController controller;
  Toolbar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return QuillSimpleToolbar(
      controller: controller,
      config: const QuillSimpleToolbarConfig(
        color: AppColors.label,
        buttonOptions: QuillSimpleToolbarButtonOptions(
          base: QuillToolbarBaseButtonOptions(
            iconTheme: QuillIconTheme(
              iconButtonUnselectedData: IconButtonData(
                color: AppColors.toolbar,
              ),
              iconButtonSelectedData: IconButtonData(color: Colors.black),
            ),
          ),
        ),

        showBoldButton: true,
        showItalicButton: true,
        showUnderLineButton: true,
        showLink: true,
        showListBullets: true,
        showListNumbers: true,
        showQuote: true,

        showStrikeThrough: false,
        showColorButton: false,
        showBackgroundColorButton: false,
        showCodeBlock: false,
        showAlignmentButtons: false,

        showClearFormat: false,
        showDirection: false,
        showUndo: false,
        showRedo: false,
        showSubscript: false,
        showFontFamily: false,
        showFontSize: false,
        showInlineCode: false,
        showSuperscript: false,
        showHeaderStyle: false,
        showSearchButton: false,
        showDividers: false,
        showIndent: false,
      ),
    );
  }
}
