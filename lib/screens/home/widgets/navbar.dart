import 'package:flutter/material.dart';
import '../../../app_theme.dart';
import '../../../constants/app_strings.dart';

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isDesktop = width > 900;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.eco, color: AppTheme.accentGreen, size: 32),
              const SizedBox(width: 8),
              Text(
                '${AppStrings.navBrandTop}\n${AppStrings.navBrandBottom}',
                style: const TextStyle(
                  fontWeight: FontWeight.w900, // Fixed: Changed from .black to .w900
                  fontSize: 18,
                  color: AppTheme.primaryGreen,
                  height: 1.1,
                ), // Fixed: Removed 'const' from TextStyle to allow clean string interpolation
              ),
            ],
          ),
          if (isDesktop)
            Row(
              children: [
                _navItem('Home', isActive: true),
                _navItem('About Us'),
                _navItem('Our Solutions'),
                _navItem('Our Impact'),
                _navItem('Projects'),
                _navItem('Contact'),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                  ),
                  child: const Text('Partner With Us →'),
                ),
              ],
            )
          else
            IconButton(
              icon: const Icon(Icons.menu, color: AppTheme.primaryGreen),
              onPressed: () {},
            ),
        ],
      ),
    );
  }

  Widget _navItem(String title, {bool isActive = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: TextStyle(
          color: isActive ? AppTheme.primaryGreen : AppTheme.darkText,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          fontSize: 15,
        ),
      ),
    );
  }
}
