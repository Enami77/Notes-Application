import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:notes_app/core/colors.dart';
import 'package:notes_app/features/editor%20screen/models/note_model.dart';

class NotesProvider extends ChangeNotifier {
  final List<Note> notes = [];
  final _notesBox = Hive.box('notesBox');
  NotesProvider() {
    loadNotes();
  }

  void addNote(String title, String content) {
    final color = noteColors[Random().nextInt(noteColors.length)];

    final note = Note(title: title, content: content, color: color);
    notes.add(note);
    _notesBox.add({
      "title": title,
      "content": content,
      "color": color.toARGB32(),
    });
    notifyListeners();
  }

  void loadNotes() {
    for (var item in _notesBox.values) {
      notes.add(
        Note(
          title: item["title"],
          content: item["content"],
          color: Color(item["color"]),
        ),
      );
    }
    notifyListeners();
  }

  void deleteNote(int index) {
    notes.removeAt(index);
    _notesBox.deleteAt(index);
    notifyListeners();
  }
}
