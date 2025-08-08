import 'package:flutter/material.dart';
import 'package:project/models/notes_model.dart';
import 'package:project/views/widgets/notes_body_edit_view.dart';

class NotesEditView extends StatelessWidget {
  static String id = 'NotesEditView';
  final NotesModel note;
  const NotesEditView({required this.note});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: NotesBodyEditView(note: note,
      ),
    );
  }
}
