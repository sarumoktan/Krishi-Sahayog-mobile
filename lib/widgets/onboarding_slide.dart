import 'package:flutter/material.dart';
class OnboardingSlide extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData? icon;
  final bool logo;
  final String? logoPath;
  final List<String> features;

  const OnboardingSlide({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon,
    this.logo = false,
    this.logoPath,
    required this.features,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (logo && logoPath != null)
            Image.asset(logoPath!, height: 120, fit: BoxFit.contain)
          else if (icon != null)
            Icon(icon, size: 80, color: const Color(0xFF087C3D)),
          const SizedBox(height: 24),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF087C3D),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 16, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ...features.map(
            (feature) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: Color(0xFF087C3D),
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(feature)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
