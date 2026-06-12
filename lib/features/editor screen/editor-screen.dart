import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:hive/hive.dart';
import 'package:notes_app/core/colors.dart';
import 'package:notes_app/core/text-style.dart';
import 'package:notes_app/features/editor%20screen/note-provider.dart';
import 'package:notes_app/core/button.dart';
import 'package:notes_app/features/editor%20screen/widgets/toolbar.dart';
import 'package:provider/provider.dart';

class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key});

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  final QuillController contentController = QuillController.basic();
  final titleController = TextEditingController();

  @override
  void dispose() {
    contentController.dispose();
    titleController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,

      appBar: AppBar(
        backgroundColor: AppColors.primary,
        automaticallyImplyLeading: false,

        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(15),
          ),
          child: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back_ios_new, color: AppColors.secondary),
          ),
        ),

        actions: [
          Button(onpressed: () {}, icon: Icons.remove_red_eye_outlined),
          SizedBox(width: 15),
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Button(
              onpressed: () {
                context.read<NotesProvider>().addNote(
                  titleController.text,
                  contentController.document.toPlainText(),
                );

                Navigator.pop(context);
              },
              icon: Icons.save_outlined,
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 10),
                child: TextFormField(
                  controller: titleController,
                  style: AppStyles.titleContent,
                  cursorColor: AppColors.label,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Title',
                    hintStyle: AppStyles.hintTitle,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              Expanded(
                child: QuillEditor.basic(
                  controller: contentController,
                  config: QuillEditorConfig(
                    placeholder: "Type something...",

                    customStyles: DefaultStyles(
                      placeHolder: DefaultTextBlockStyle(
                        AppStyles.content,
                        const HorizontalSpacing(0, 0),
                        const VerticalSpacing(0, 0),
                        VerticalSpacing(0, 0),
                        null,
                      ),
                      paragraph: DefaultTextBlockStyle(
                        AppStyles.content,
                        const HorizontalSpacing(0, 0),
                        const VerticalSpacing(0, 0),
                        VerticalSpacing(0, 0),
                        null,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Toolbar(controller: contentController),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
