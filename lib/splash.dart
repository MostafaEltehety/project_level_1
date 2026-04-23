import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:project_level_1/login.dart';
import 'package:project_level_1/widgets/logo_text.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
     Future.delayed(Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Login(),
          ),
        );
      }
    });
   
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 130),
                LogoText(),
                SizedBox(height: 35),
                Image.asset('assets/images/logo.png', width: 800),
                Text(
                  'Lorem Ipsum ',
                  style: TextStyle(
                    fontFamily: 'inter',
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  textAlign: TextAlign.center,
                  'Lorem Ipsum is a dummy text used as placeholder',
                  style: TextStyle(fontFamily: 'interLight', fontSize: 18),
                ),
              ],
            ),
          ),
        ),

        Positioned(
          top: 0,

          left: 60,
          child: SvgPicture.asset('assets/images/line.svg'),
        ),
        Positioned(
          top: 300,
          left: 34,
          child: SvgPicture.asset('assets/images/light.svg'),
        ),

        Positioned(
          top: -50,

          left: 135,
          child: SvgPicture.asset('assets/images/line.svg'),
        ),
        Positioned(
          top: 250,
          left: 109,
          child: SvgPicture.asset('assets/images/light.svg'),
        ),
      ],
    );
  }
}
