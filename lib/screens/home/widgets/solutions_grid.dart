import 'package:flutter/material.dart';
import '../../../app_theme.dart';

class SolutionsGrid extends StatelessWidget {
  const SolutionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    int crossAxisCount = width > 1100 ? 5 : (width > 700 ? 3 : 1);

    return Container(
      color: AppTheme.primaryGreen,
      padding: const EdgeInsets.all(40),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 0.85,
        children: [
          _buildCard(Icons.recycling, 'Organic Waste Collection', 'Collecting fruit & vegetable waste from vendors, markets, and the community.'),
          _buildCard(Icons.bolt, 'Biogas Energy', 'Converting organic waste into clean biogas for cooking, heating, and power generation.'),
          _buildCard(Icons.egg, 'Poultry Farming', 'Sustainable poultry production with a focus on animal welfare and food security.'),
          _buildCard(Icons.grass, 'Organic Fertilizer', 'Nutrient-rich fertilizer from digestate to improve soil health and crop productivity.'),
          _buildCard(Icons.group, 'Community Impact', 'Creating jobs, supporting local communities, and promoting environmental sustainability.'),
        ],
      ),
    );
  }

  Widget _buildCard(IconData icon, String title, String description) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            radius: 24,
            child: Icon(icon, color: AppTheme.primaryGreen, size: 24),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
          ),
        ],
      ),
    );
  }
}
