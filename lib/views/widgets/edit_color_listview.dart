import 'package:flutter/material.dart';
import 'package:project/constant.dart';
import 'package:project/models/notes_model.dart';
import 'package:project/views/widgets/color_item.dart';

class EditColorListView extends StatefulWidget {
  final NotesModel note;

  const EditColorListView({required this.note});
  @override
  State<EditColorListView> createState() => _EditColorListViewState();
}

class _EditColorListViewState extends State<EditColorListView> {
  late int currentindex;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    currentindex = Kcolors.indexOf(Color(widget.note.color));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: Kcolors.length,
          itemBuilder: (context, index) {
            return GestureDetector(
                onTap: () {
                  setState(() {
                    currentindex = index;
                    widget.note.color = Kcolors[index].value;
                  });
                },
                child: ColorItem(
                  color: Kcolors[index],
                  isClicked: currentindex == index,
                ));
          }),
    );
  }
}
