import 'package:bloc/bloc.dart';
import 'package:hive/hive.dart';
import 'package:meta/meta.dart';
import 'package:project/constant.dart';
import 'package:project/models/notes_model.dart';

part 'note_state.dart';

class NoteCubit extends Cubit<NoteState> {
  NoteCubit() : super(NoteInitial());
  List<NotesModel> notes = [];
  fetchAllNotes() {
    var noteBox = Hive.box<NotesModel>(kBoxName);

    notes = noteBox.values.toList();
    emit(NoteSuccess());
  }
}
