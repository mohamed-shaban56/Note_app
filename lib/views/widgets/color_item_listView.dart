import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/constant.dart';
import 'package:project/cubit/add_node_cubit.dart';
import 'package:project/views/widgets/color_item.dart';

class ColorItemListView extends StatefulWidget {
  @override
  State<ColorItemListView> createState() => _ColorItemListViewState();
}

class _ColorItemListViewState extends State<ColorItemListView> {
  int? currentindex;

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
                    BlocProvider.of<AddNoteCubit>(context).color =
                        Kcolors[index];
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
