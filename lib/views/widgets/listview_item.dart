// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/cubit/note_cubit.dart';
import 'package:project/models/notes_model.dart';
import 'package:project/views/widgets/custom_notes_item.dart';

class ListViewItem extends StatelessWidget {
  List<NotesModel> notes = [];
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteCubit, NoteState>(
      builder: (context, state) {
        notes = BlocProvider.of<NoteCubit>(context).notes;
        return ListView.builder(
            itemCount: notes.length,
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: CustomNotesItem(note: notes[index])));
      },
    );
  }
}
