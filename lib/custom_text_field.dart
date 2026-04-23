import 'package:flutter/material.dart';
import 'package:project_level_1/colors_app.dart';

class CustomTextField extends StatelessWidget {
    const CustomTextField({super.key, required this.hint, required this.icon, required this.controller});
   final TextEditingController controller ;
   final String hint;
   final IconData icon;
  @override
  Widget build(BuildContext context) {

    return 
                TextField(
                  controller: controller,
                
                  decoration: InputDecoration(border: OutlineInputBorder(),
                  hintText: hint,
                  prefixIcon: Icon(icon),
                  filled: true,
                  fillColor: Color(0xFFF2F2F2),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey)
                  ),
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(
                    color: ColorsApp.primary
                  ))),
                   
                )
             ;
  }
}