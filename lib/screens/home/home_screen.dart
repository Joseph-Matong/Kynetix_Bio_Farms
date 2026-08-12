import 'package:flutter/material.dart';
import 'widgets/navbar.dart';
import 'widgets/hero_section.dart';
import 'widgets/solutions_grid.dart';
import 'widgets/circular_model_section.dart';
import 'widgets/impact_section.dart';
import 'widgets/footer_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SelectionArea(
        child: SingleChildScrollView(
          child: Column(
            children: const [
              Navbar(),
              HeroSection(),
              SolutionsGrid(),
              CircularModelSection(),
              ImpactSection(),
              FooterSection(),
            ],
          ),
        ),
      ),
    );
  }
}
