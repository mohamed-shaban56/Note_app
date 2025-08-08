import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/constant.dart';
import 'package:project/cubit/add_node_cubit.dart';
import 'package:project/cubit/add_node_state.dart';
import 'package:project/cubit/note_cubit.dart';
import 'package:project/views/widgets/add_form_validate.dart';

class AddNotesSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddNoteCubit(),
      child: BlocConsumer<AddNoteCubit, AddNodeState>(
        listener: (context, state) {
          if (state is AddNodeSccessful) {
            BlocProvider.of<NoteCubit>(context).fetchAllNotes();
            ShowSnackBar(context,
                userMessege: 'The note was added successfully');
            Navigator.pop(context);
          } else if (state is AddNodeFailure) {
            ShowSnackBar(context, userMessege: state.errorMessege);
          }
        },
        builder: (context, state) {
          return AbsorbPointer(
            absorbing: State is AddNodeLoading ? true : false,
            child: Container(
              color: Colors.transparent,
              child: Padding(
                padding: EdgeInsets.only(
                    top: 18,
                    left: 12,
                    right: 12,
                    bottom: MediaQuery.of(context).viewInsets.bottom),
                child: SingleChildScrollView(child: AddFormValidate()),
              ),
            ),
          );
        },
      ),
    );
  }
}
