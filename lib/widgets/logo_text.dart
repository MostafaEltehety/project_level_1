import 'package:flutter/material.dart';
import 'package:project_level_1/colors_app.dart';

class LogoText extends StatelessWidget {
  const LogoText({super.key});

  @override
  Widget build(BuildContext context) {
    return  
            ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                colors: [ColorsApp.primary, ColorsApp.secondary],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
              child: Text(
                "LOGO",
                style: TextStyle(
                  fontFamily: 'prime',
                  fontWeight: FontWeight.w500,
                  fontSize: 60,
                  color: Colors.white
                ),
              ),
            )
        ;
  }
}