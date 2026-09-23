import 'package:flutter/material.dart';

import '../../../data/mock/mock_opportunities.dart';
import '../../../data/models/opportunity.dart';

class OpportunityStatsSection extends StatelessWidget {
  final int rentIn;
  final int leaseOut;

  const OpportunityStatsSection({
    super.key,
    required this.rentIn,
    required this.leaseOut,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Opportunities',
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
              child: _OpportunityCard(count: rentIn, title: 'To rent-in'),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _OpportunityCard(count: leaseOut, title: 'To lease-out'),
            ),
          ],
        ),
      ],
    );
  }
}

class _OpportunityCard extends StatelessWidget {
  final int count;
  final String title;

  const _OpportunityCard({required this.count, required this.title});

  @override
  Widget build(BuildContext context) {
    // Krushna is intentionally first.
    final people = mockOpportunities.take(3).toList();

    return Container(
      height: 108,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '$count',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 14),

              // Real profile images
              SizedBox(
                width: 78,
                height: 34,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    if (people.isNotEmpty)
                      _Avatar(left: 0, opportunity: people[0]),

                    if (people.length > 1)
                      _Avatar(left: 17, opportunity: people[1]),

                    if (people.length > 2)
                      _Avatar(left: 34, opportunity: people[2]),

                    // Remaining people
                    Positioned(
                      left: 49,
                      top: 3,
                      child: Container(
                        width: 29,
                        height: 29,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF1F2F3),
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text(
                            '+2',
                            style: TextStyle(
                              fontSize: 10,
                              color: Color(0xFF666666),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(fontSize: 14, color: Color(0xFF777777)),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final double left;
  final Opportunity opportunity;

  const _Avatar({required this.left, required this.opportunity});

  @override
  Widget build(BuildContext context) {
    Widget image;

    if (opportunity.imageAsset != null) {
      image = Image.asset(
        opportunity.imageAsset!,
        width: 34,
        height: 34,
        fit: BoxFit.cover,
      );
    } else if (opportunity.imageUrl != null) {
      image = Image.network(
        opportunity.imageUrl!,
        width: 34,
        height: 34,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) {
          return const ColoredBox(color: Color(0xFFE3E7EB));
        },
      );
    } else {
      image = const ColoredBox(color: Color(0xFFE3E7EB));
    }

    return Positioned(
      left: left,
      top: 0,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: ClipOval(child: image),
      ),
    );
  }
}
