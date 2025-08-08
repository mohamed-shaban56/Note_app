import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/constant.dart';
import 'package:project/cubit/note_cubit.dart';
import 'package:project/models/notes_model.dart';
import 'package:project/views/notes_view.dart';

import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  await Hive.initFlutter();
   Hive.registerAdapter(NotesModelAdapter());
  await Hive.openBox<NotesModel>(kBoxName);
 
  runApp(DevicePreview(
    enabled: true,
    builder: (context) => NotesApp(),
  ));
}

class NotesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NoteCubit(),
      child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: Brightness.dark,
          ),
          home:const NotesView()),
    );
  }
}
