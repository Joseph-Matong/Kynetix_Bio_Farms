import 'package:flutter/material.dart';
import '../../../constants/app_strings.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isDesktop = width > 800;

    return Container(
      color: const Color(0xFF0F2A1D),
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Flex(
            direction: isDesktop ? Axis.horizontal : Axis.vertical,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildFooterColumn(AppStrings.appTitle, ['Building a sustainable future\nfor generations to come.']),
              _buildFooterColumn('Quick Links', ['Home', 'About Us', 'Our Solutions', 'Projects', 'Our Impact', 'Contact']),
              _buildFooterColumn('Contact Us', ['+27 83 000 0000', 'info@kynetixbiofarm.co.za', 'Excelsior, Free State, South Africa']),
            ],
          ),
          const Divider(color: Colors.white12, height: 40),
          const Text(AppStrings.footerCopyright, style: TextStyle(color: Colors.white38, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildFooterColumn(String title, List<String> items) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 16),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(item, style: const TextStyle(color: Colors.white70, fontSize: 14)),
              )),
        ],
      ),
    );
  }
}
