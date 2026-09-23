import 'package:flutter/material.dart';

import 'dashboard_stat_card.dart';

class PropertyStatsSection extends StatelessWidget {
  final int allListings;
  final int underOnboarding;

  const PropertyStatsSection({
    super.key,
    required this.allListings,
    required this.underOnboarding,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Properties',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w600,
            color: Color(0xFF333333),
          ),
        ),

        const SizedBox(height: 14),

        Row(
          children: [
            Expanded(
              child: DashboardStatCard(
                value: allListings,
                title: 'All listings',
                icon: Icons.home_outlined,
                iconBackground: const Color(0xFFEAF8E7),
                iconColor: const Color(0xFF65B94C),
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: DashboardStatCard(
                value: underOnboarding,
                title: 'Under Onboarding',
                icon: Icons.home_work_outlined,
                iconBackground: const Color(0xFFEAF0FF),
                iconColor: const Color(0xFF496DCC),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
