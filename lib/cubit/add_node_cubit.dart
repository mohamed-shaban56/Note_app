import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:project/constant.dart';
import 'package:project/cubit/add_node_state.dart';
import 'package:project/models/notes_model.dart';

class AddNoteCubit extends Cubit<AddNodeState> {
  AddNoteCubit() : super(AddNodeInitial());
  Color color = const Color(0xFF60AB9A);
  addNote(NotesModel notes) {
    notes.color = color.value;
    emit(AddNodeLoading());
    try {
      var notebox = Hive.box<NotesModel>(kBoxName);
      emit(AddNodeSccessful());
      notebox.add(notes);
    } on Exception catch (e) {
      emit(AddNodeFailure(errorMessege: e.toString()));
    }
  }
}
