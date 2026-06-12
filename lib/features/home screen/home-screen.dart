import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:notes_app/core/colors.dart';
import 'package:notes_app/core/text-style.dart';
import 'package:notes_app/features/editor%20screen/editor-screen.dart';
import 'package:notes_app/features/editor%20screen/note-provider.dart';
import 'package:notes_app/core/button.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(30),
        ),
        backgroundColor: AppColors.secondary,
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => EditorScreen()));
        },
        child: Icon(Icons.add, color: AppColors.primary, size: 35),
      ),

      backgroundColor: AppColors.primary,
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: AppColors.primary,
        title: Text("Notes", style: AppStyles.primary),
        actions: [
          Button(onpressed: () {}, icon: Icons.search),
          SizedBox(width: 15),
          Padding(
            padding: EdgeInsetsGeometry.only(right: 10),
            child: Button(onpressed: () {}, icon: Icons.info_outline),
          ),
        ],
      ),
      body: SafeArea(
        child: Consumer<NotesProvider>(
          builder: (context, provider, child) {
            return Padding(
              padding: EdgeInsets.only(left: 10, top: 20),
              child: ListView.builder(
                itemCount: provider.notes.length,
                itemBuilder: (context, index) {
                  final note = provider.notes[index];

                  return Dismissible(
                    key: UniqueKey(),
                    direction: DismissDirection.endToStart,

                    background: Container(
                      width: MediaQuery.of(context).size.width * 0.92,
                      margin: const EdgeInsets.all(5),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      alignment: Alignment.centerRight,
                      child: Center(
                        child: const Icon(
                          Icons.delete,
                          color: Colors.white,
                          size: 35,
                        ),
                      ),
                    ),

                    onDismissed: (direction) {
                      provider.deleteNote(index);
                    },

                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.93,
                      margin: EdgeInsets.all(5),
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: note.color,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(note.title, style: AppStyles.noteTitle),
                          Text(note.content, style: AppStyles.noteContent),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
