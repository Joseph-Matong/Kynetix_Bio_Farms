import 'package:flutter/material.dart';
import '../../../app_theme.dart';

class ImpactSection extends StatelessWidget {
  const ImpactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    int crossAxisCount = width > 900 ? 5 : (width > 600 ? 3 : 1);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Our Impact', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primaryGreen)),
          const SizedBox(height: 40),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1.2,
            children: [
              _buildMetric(Icons.restore_from_trash, '150', 'Tonnes', 'Organic waste diverted'),
              _buildMetric(Icons.opacity, '4,200', 'm³', 'Renewable energy produced'),
              _buildMetric(Icons.person_outline, '25', 'Jobs', 'Created locally'),
              _buildMetric(Icons.agriculture, '80', 'Farmers', 'Supported with fertilizer'),
              _buildMetric(Icons.co2, '310', 'Tonnes', 'CO₂ emissions reduced'),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildMetric(IconData icon, String value, String unit, String label) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppTheme.primaryGreen, size: 32),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$value $unit', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(label, style: const TextStyle(fontSize: 13, color: Colors.grey)),
            ],
          ),
        ),
      ],
    );
  }
}
