import 'package:flutter/material.dart';

// Yo widget le onboarding ko button banaunchha
class OnboardingButton extends StatelessWidget {
  const OnboardingButton({
    super.key,

    // Arko page bata button ko text receive garne
    required this.text,

    // Button click garda kun function chalaune bhanera receive garne
    required this.onPressed,
  });

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // Button lai pura width dine
      width: double.infinity,

      // Button ko height set garne
      height: 55,

      child: ElevatedButton(
        // Button click garda function call garne
        onPressed: onPressed,

        // Button ko design milaune
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF087C3D),
          foregroundColor: Colors.white,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),

        // Button bhitra text ra arrow dekhaune
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(width: 10),

            const Icon(Icons.arrow_forward),
          ],
        ),
      ),
    );
  }
}