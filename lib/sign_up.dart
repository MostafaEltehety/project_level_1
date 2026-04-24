import 'package:flutter/material.dart';
import 'package:project_level_1/colors_app.dart';
import 'package:project_level_1/custom_text_field.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});
  @override
  Widget build(BuildContext context) {
TextEditingController fname=TextEditingController();
TextEditingController lname=TextEditingController();
TextEditingController uname=TextEditingController();
TextEditingController email=TextEditingController();
TextEditingController passwrd=TextEditingController();
TextEditingController cpasswrd=TextEditingController();

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
             
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
             SizedBox(height: 90,),
                Text('Let’s Get Started!',style: TextStyle(
                            fontFamily: 'inter',
                            fontWeight: FontWeight.w700,
                            fontSize: 24,
                          ),),     SizedBox(height: 20,),
             Text('Create an account on MNZL to get all features',style: TextStyle(
                            fontFamily: 'interLight',
                           
                            fontSize: 14,
                          ),),
             SizedBox(height: 20,),
          CustomTextField(hint: 'First Name', icon: Icons.person_2, controller: fname),    SizedBox(height: 20,),
          CustomTextField(hint: 'Last Name', icon: Icons.person_2, controller: lname),    SizedBox(height: 20,),
          CustomTextField(hint: 'User Name', icon: Icons.person_2, controller: uname),    SizedBox(height: 20,),
          CustomTextField(hint: 'Email', icon: Icons.email, controller: email),    SizedBox(height: 20,),
          CustomTextField(hint: 'Password', icon: Icons.lock, controller: passwrd,obscureText: true,),    SizedBox(height: 20,),
          CustomTextField(hint: 'Confirm Password', icon: Icons.lock, controller: cpasswrd,obscureText: true),    SizedBox(height: 20,),
          
              SizedBox(height: 20,),
          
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
                        "CREATE",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white
                        ),
                      ),
                    ),
                  ),
                    SizedBox(height: 20,),
   
   
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                     crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                     Text(
                      textAlign: TextAlign.center,
                      'Already have an account?',
                      style: TextStyle(fontFamily: 'interLight', fontSize: 18),
                    ),
                      TextButton(onPressed: ()=>{Navigator.pushNamed(context, "/login" )}, child:  Text(
                      textAlign: TextAlign.center,
                      ' Login here',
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
    );
  }
}