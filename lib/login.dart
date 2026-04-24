import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:project_level_1/colors_app.dart';
import 'package:project_level_1/custom_text_field.dart';
import 'package:project_level_1/widgets/logo_text.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController email = TextEditingController();
    TextEditingController password = TextEditingController();
     return Stack(
      children: [
        Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 90),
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
                  CustomTextField(
                    hint: 'Username',
                    icon: Icons.person_2_outlined,
                    controller: email,
                  ),

                  SizedBox(height: 30),
                  CustomTextField(
                    hint: 'Password',
                    icon: Icons.lock,
                    controller: password,
                    obscureText: true,
                  ),
                  SizedBox(height: 10),

                  Align(
                    alignment: AlignmentGeometry.centerRight,
                    child: Text(
                      textAlign: TextAlign.center,
                      'Forgot Password?',
                      style: TextStyle(fontFamily: 'interLight', fontSize: 18),
                    ),
                  ),

                  SizedBox(height: 70),

                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      gradient: LinearGradient(
                        colors: [ColorsApp.primary, ColorsApp.secondary],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      boxShadow: [BoxShadow(
                        color: Colors.grey,
                     blurRadius: 10,
                     spreadRadius: .02
                      )]
                    ),

                    width: 199,
                    height: 53,
                    child: Center(
                      child: Text(
                        "LOG IN",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white
                        ),
                      ),
                    ),
                  ),
                
                  SizedBox(height: 20,),
                  
                  Align(
                    alignment: AlignmentGeometry.center,
                    child: Text(
                      textAlign: TextAlign.center,
                      'Or sign up using',
                      style: TextStyle(fontFamily: 'interLight', fontSize: 18),
                    ),
                  ),
  SizedBox(height: 10,),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/face.png',width: 60,),
                      Image.asset('assets/images/instgram.png',width: 60,),
                      Image.asset('assets/images/twitter.png',width: 60,),
                    ],
                  ),
                         SizedBox(height: 20,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                     crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                     Text(
                      textAlign: TextAlign.center,
                      'Don’t have an account?',
                      style: TextStyle(fontFamily: 'interLight', fontSize: 18),
                    ),
                      TextButton(onPressed: ()=>{Navigator.pushNamed(context, "/signup" )}, child:  Text(
                      textAlign: TextAlign.center,
                      ' Sign Up',
                      style: TextStyle(fontFamily: 'interLight', fontSize: 18,fontWeight: FontWeight.bold),
                    ),
                      ) 
                    ],
                  ), 
              SizedBox(height: 50,),      
                ],
                      
              ),
              
            ),
          ),
        ),
        Positioned(top: -40,child: SvgPicture.asset('assets/images/Rectangle 12.svg'),),
        Positioned(top: -40,child: SvgPicture.asset('assets/images/Rectangle 11.svg')),
      ],
    );
  }
}
