import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:project/cubit/add_node_cubit.dart';
import 'package:project/cubit/add_node_state.dart';
import 'package:project/models/notes_model.dart';
import 'package:project/views/widgets/Custom_text_Form_filed.dart';
import 'package:project/views/widgets/color_item_listView.dart';
import 'package:project/views/widgets/custome_buttom.dart';

class AddFormValidate extends StatefulWidget {
  @override
  State<AddFormValidate> createState() => _AddFormValidateState();
}

class _AddFormValidateState extends State<AddFormValidate> {
  String formattedCurrentDate = DateFormat.yMMMd().format(DateTime.now());
  String? title, subTitle;
  GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(children: [
        CustomTextFormfild(
            onChanged: (data) {
              title = data;
            },
            hinttext: 'title'),
        CustomTextFormfild(
            onChanged: (data) {
              subTitle = data;
            },
            hinttext: 'content',
            maxLine: 5),
        const SizedBox(
          height: 16,
        ),
        ColorItemListView(),
        const SizedBox(
          height: 50,
        ),
        BlocBuilder<AddNoteCubit, AddNodeState>(
          builder: (context, state) {
            return CustomButtom(
              isLoadding: state is AddNodeLoading ? true : false,
              onTap: () {
                if (formKey.currentState!.validate()) {
                  formKey.currentState!.save();

                  BlocProvider.of<AddNoteCubit>(context).addNote(NotesModel(
                      title: title!,
                      subTitle: subTitle!,
                      color: Colors.cyan.value,
                      date: formattedCurrentDate));
                } else {
                  AutovalidateMode.always;
                }
              },
            );
          },
        ),
        const SizedBox(
          height: 32,
        )
      ]),
    );
  }
}
