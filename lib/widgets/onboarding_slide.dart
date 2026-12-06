//Yo file le onboarding ko euta page ko design banaunchha. Hami yehi widget 3 ota pages ma reuse garchhau.


import 'package:flutter/material.dart';

class OnboardingSlide extends StatelessWidget {
  const OnboardingSlide({
    super.key,
    });

     // Receive values from another file
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.features,

    // Show the logo if true, otherwise show an icon
    this.logo = false,
  });

  // Variables to receive data from another file
  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> features;
  final bool logo;

  @override
  Widget build(BuildContext context) {
    //add space on the left and right sides
    return Padding (
      child:Column(
        children:[
          const SizedBox(height:25),
          

      )


    );
    

    
  }
}