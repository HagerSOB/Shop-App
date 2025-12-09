import 'package:flutter/material.dart';

class CustomTextFilde extends StatelessWidget {
  CustomTextFilde({ required this.hintText,this.onChanged,this.obscure=false,this.inputType});
  String ? hintText;
  Function(String) ?onChanged;
  bool ?obscure;
  TextInputType ? inputType;
  @override
  Widget build(BuildContext context) {
    return  TextField(
      keyboardType: inputType,
      obscureText:obscure! ,
      onChanged: onChanged ,
      decoration: InputDecoration(
          hintText:hintText ,
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(),
            borderRadius: BorderRadius.circular(10)
          ),
          border: OutlineInputBorder(
              borderSide: BorderSide(
                ),
              borderRadius: BorderRadius.circular(10)

          )
      ),
    );
  }
}



