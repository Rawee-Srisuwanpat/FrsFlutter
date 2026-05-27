import 'package:flutter/material.dart';

class textFormField extends StatelessWidget {
  const textFormField(
      {super.key,
      required this.controller,
      this.focusNode,
      required this.hintName,
      required this.icon,
      required this.obsecureText,
      required this.inputType,
      this.labelName});

  final TextEditingController controller;
  final FocusNode? focusNode ;
  final String hintName;
  final IconData icon;
  final bool obsecureText;
  final TextInputType inputType;
  final String? labelName;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Container(
      margin: EdgeInsets.only(top: height * 0.03),
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        obscureText: obsecureText,
        keyboardType: inputType,
        //add validate
        // validator: (value) {
        //   if (value == null || value.isEmpty) {
        //     return "Please Enter $hintName";
        //   }
        //   if ((hintName == "E-mail") && (validateEmail(value) == false)) {
        //     return "Please Enter Valid E-mail";
        //   }
        //   return null;
        // },
        decoration: InputDecoration(
          floatingLabelBehavior: FloatingLabelBehavior.always,
          enabledBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5)),
            borderSide: BorderSide(
              color: Color(0xff2e37a4),
            ),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(5),
            ),
            borderSide: BorderSide(
              color: Color(0xff2d6af5),
              width: 3,
            ),
          ),
          label: Text.rich(
            TextSpan(
              children: [
                TextSpan(text: labelName),
                const TextSpan(
                  text: ' *',
                  style: TextStyle(
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
          prefixIcon: Icon(icon),
          // labelText: labelName,
          hintText: hintName,
          fillColor: Colors.grey[200],
          filled: true,
        ),
        cursorColor: const Color(0xff2e37a4),
      ),
    );
  }
}
