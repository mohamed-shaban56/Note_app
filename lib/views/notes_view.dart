import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/constant.dart';
import 'package:project/cubit/note_cubit.dart';
import 'package:project/views/widgets/add_notes_sheet.dart';
import 'package:project/views/widgets/custom_app_bar.dart';
import 'package:project/views/widgets/listview_item.dart';

class NotesView extends StatefulWidget {
  const NotesView({super.key});

  @override
  State<NotesView> createState() => _NotesViewState();
}

class _NotesViewState extends State<NotesView> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<NoteCubit>(context).fetchAllNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 26),
        child: Column(
          children: [
            const CustomAppBar(
              title: 'Notes',
              icon: Icons.search,
            ),
            Expanded(
                child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: ListViewItem()))
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // BlocProvider.of<NoteCubit>(context).fetchAllNotes();
          showModalBottomSheet(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              context: context,
              builder: (context) => AddNotesSheet());
        },
        child: Container(
          decoration: BoxDecoration(
              color: KPrimarycolor, borderRadius: BorderRadius.circular(16)),
          child: const Center(
              child: Icon(
            Icons.add,
            color: Colors.black,
            size: 28,
          )),
        ),
      ),
    );
  }
}
