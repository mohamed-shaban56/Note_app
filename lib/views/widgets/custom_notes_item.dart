import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/cubit/note_cubit.dart';
import 'package:project/models/notes_model.dart';
import 'package:project/views/notes_edit_view.dart';

// ignore: must_be_immutable
class CustomNotesItem extends StatelessWidget {
  NotesModel note;

  CustomNotesItem({required this.note});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => NotesEditView(
                      note: note,
                    )));
      },
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16), color: Color(note.color)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            ListTile(
              title: Text(note.title,
                  style: const TextStyle(color: Colors.black, fontSize: 27)),
              subtitle: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Text(note.subTitle,
                      style: TextStyle(
                          color: Colors.black.withOpacity(.5), fontSize: 20))),
              trailing: IconButton(
                  onPressed: () {
                    note.delete();
                    BlocProvider.of<NoteCubit>(context).fetchAllNotes();
                  },
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.black,
                  )),
            ),
            Padding(
                padding: const EdgeInsets.only(right: 34),
                child: Text(note.date,
                    style: TextStyle(
                        color: Colors.black.withOpacity(.5), fontSize: 15)))
          ]),
        ),
      ),
    );
  }
}
