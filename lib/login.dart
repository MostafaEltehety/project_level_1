import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:project_level_1/custom_text_field.dart';
 import 'package:project_level_1/widgets/logo_text.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController email = TextEditingController();

    return Stack(
      children: [
        Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                SizedBox(height: 160),
                Center(child: LogoText()),
                Text(
                  'Welcome back!',
                  style: TextStyle(
                    fontFamily: 'inter',
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  textAlign: TextAlign.center,
                  'Log in to existing LOGO account',
                  style: TextStyle(fontFamily: 'interLight', fontSize: 18),
                ),
                SizedBox(height: 30),
              CustomTextField(hint: 'Username', icon: Icons.person_2_outlined,controller: email,),
              ],
            ),
          ),
        ),
        Positioned(child: SvgPicture.asset('assets/images/Rectangle 12.svg')),
        Positioned(child: SvgPicture.asset('assets/images/Rectangle 11.svg')),
      ],
    );
  }
}
