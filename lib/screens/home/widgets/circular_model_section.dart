import 'package:flutter/material.dart';
import '../../../app_theme.dart';

class CircularModelSection extends StatelessWidget {
  const CircularModelSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isDesktop = width > 900;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
      color: AppTheme.lightBg,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Our Circular\nEconomy Model', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primaryGreen)),
          const SizedBox(height: 10),
          const Text('We close the loop by turning waste into resources and feeding the cycle of sustainability.', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 40),
          Flex(
            direction: isDesktop ? Axis.horizontal : Axis.vertical,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStep(Icons.delete_outline, 'Organic Waste\nCollection'),
              _buildArrow(isDesktop),
              _buildStep(Icons.local_fire_department, 'Biogas\nDigestion'),
              _buildArrow(isDesktop),
              _buildStep(Icons.bolt, 'Biogas Energy\n+ Fertilizer'),
              _buildArrow(isDesktop),
              _buildStep(Icons.eco, 'Poultry &\nCrops'),
              _buildArrow(isDesktop),
              _buildStep(Icons.restaurant, 'Food Production\n& Community Dev'),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildStep(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 40, color: AppTheme.primaryGreen),
        const SizedBox(height: 12),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildArrow(bool isDesktop) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: isDesktop ? 0 : 16),
      child: Icon(
        isDesktop ? Icons.arrow_forward : Icons.arrow_downward,
        color: Colors.grey,
        size: 20,
      ),
    );
  }
}
