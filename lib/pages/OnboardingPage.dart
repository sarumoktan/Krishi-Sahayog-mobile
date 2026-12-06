import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Onboardingpage extends StatefulWidget {
  const Onboardingpage({super.key});

  @override
  State<Onboardingpage> createState() => _OnboardingPageState();
}
class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController(); // Page change garna PageController use gareko
  int currentPage = 0;
  final int totalPages = 3;           // Total onboarding pages 3 ota chhan
  void nextPage() {                  // Arko page ma jana yo function use garne
  if (currentPage < totalPages - 1) { // Last page ma pugya chaina bhane next page ma jane
  _pageController.nextPage(           // Arko page ma animation sanga move garne
    duration: const Duration(milliseconds: 400),
    curve: Curve.easeInOut,);

  }else{




    //Last page ma pugesi loginpage lhulne
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),),}
  }



  @override
  void dispose() {
    _pageController.dispose();   // PageController ko kaam sakiyesi close garne

    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.white,

      body:SafeArea(
        child: Column(
          children: [
            Expanded(  //Pageview le left ra right swip garna dinxa
              child: PageView(
                controller: _pageController,           // PageView lai controller sanga connect gareko
                onPageChanged:(index) {                //Page change huda yo function chalchha
                  setState() {
                    currentPage = index;
                  });
  },

  //hamro 3 ota onboarding pages 


        
  }
}
