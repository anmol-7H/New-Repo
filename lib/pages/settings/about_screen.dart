
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Money Flow'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 24),

            // App Logo
            Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.12),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.account_balance_wallet_rounded,
                size: 48,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 16),

            // App Name
            const Text(
              'Money Flow',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              'Manage your money smarter.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 30),

            // Description
            _sectionCard(
              title: 'About the App',
              child: const Text(
                'Money Flow helps you take control of your '
                    'finances by tracking your income and expenses. '
                    'Understand your spending habits and make '
                    'smarter financial decisions.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.6,
                ),
              ),
            ),

            const SizedBox(height: 18),

            // Features
            _sectionCard(
              title: 'What You Can Do',
              child: Column(
                children: [
                  _featureTile(
                    Icons.trending_up_rounded,
                    'Track Income',
                    'Keep track of the money you earn.',
                  ),
                  _featureTile(
                    Icons.trending_down_rounded,
                    'Track Expenses',
                    'Monitor where your money goes.',
                  ),
                  _featureTile(
                    Icons.pie_chart_outline_rounded,
                    'Financial Insights',
                    'Understand your spending patterns.',
                  ),
                  _featureTile(
                    Icons.bar_chart_rounded,
                    'View Reports',
                    'Get a clear picture of your finances.',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // App Information
            _sectionCard(
              title: 'App Information',
              child: Column(
                children: [
                  _infoTile('App Name', 'Money Flow'),
                  _infoTile('Version', '1.0.0'),
                  _infoTile('Developer', 'Ravikant Vishwakarma'),
                ],
              ),
            ),

            const SizedBox(height: 28),

            Text(
              'Made with ❤️ for smarter money management.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              '© 2026 Money Flow. All rights reserved.',
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade500,
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  static Widget _sectionCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.grey.withOpacity(0.07),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  static Widget _featureTile(
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, size: 24, color: Colors.green),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _infoTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(color: Colors.grey.shade600),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
