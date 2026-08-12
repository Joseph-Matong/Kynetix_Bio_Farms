import 'package:flutter/material.dart';
import '../../../app_theme.dart';
import '../../../constants/app_strings.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isDesktop = width > 900;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      child: Flex(
        direction: isDesktop ? Axis.horizontal : Axis.vertical,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: isDesktop ? 1 : 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.heroTitle,
                  style: TextStyle(
                    fontSize: isDesktop ? 44 : 28,
                    fontWeight: FontWeight.w900, // Fixed: Changed from .black to .w900
                    color: AppTheme.primaryGreen,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  AppStrings.heroDescription,
                  style: const TextStyle(fontSize: 16, color: Colors.grey, height: 1.5),
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryGreen,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                      ),
                      child: const Text('Our Solutions →'),
                    ),
                    const SizedBox(width: 15),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppTheme.primaryGreen),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                      ),
                      child: const Text('Learn More', style: TextStyle(color: AppTheme.primaryGreen)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 40, height: 40),
          Expanded(
            flex: isDesktop ? 1 : 0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 400,
                color: Colors.grey.shade200,
                child: const Center(child: Icon(Icons.image, size: 64, color: Colors.grey)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
