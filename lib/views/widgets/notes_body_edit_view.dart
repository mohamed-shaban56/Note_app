import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/constant.dart';
import 'package:project/cubit/note_cubit.dart';
import 'package:project/models/notes_model.dart';
import 'package:project/views/widgets/custom_app_bar.dart';
import 'package:project/views/widgets/custom_text_fild.dart';
import 'package:project/views/widgets/edit_color_listview.dart';

class NotesBodyEditView extends StatefulWidget {
  final NotesModel note;
  NotesBodyEditView({required this.note});

  @override
  State<NotesBodyEditView> createState() => _NotesBodyEditViewState();
}

class _NotesBodyEditViewState extends State<NotesBodyEditView> {
  String? title, subtitle;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 26),
      child: Column(
        children: [
          CustomAppBar(
            onpressed: () {
              widget.note.title = title ?? widget.note.title;
              widget.note.subTitle = subtitle ?? widget.note.title;
              widget.note.save();
              BlocProvider.of<NoteCubit>(context).fetchAllNotes();
              Navigator.pop(context);
              ShowSnackBar(context,
                  userMessege: 'The note has been successfully modified');
            },
            title: 'Edit Notes',
            icon: Icons.check,
          ),
          const SizedBox(
            height: 50,
          ),
          CustomTextfild(
              onchanged: (data) {
                title = data;
              },
              hinttext: widget.note.title),
          CustomTextfild(
            onchanged: (data) {
              subtitle = data;
            },
            hinttext: widget.note.subTitle,
            maxLine: 5,
          ),
          const SizedBox(
            height: 12,
          ),
          EditColorListView(
            note: widget.note,
          )
        ],
      ),
    );
  }
}
