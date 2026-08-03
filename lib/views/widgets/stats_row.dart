import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class StatsRow extends StatelessWidget {
  final bool isMobile;

  const StatsRow({super.key, this.isMobile = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isMobile ? double.infinity : null,
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 16 : 20,
        horizontal: isMobile ? 12 : 28,
      ),
      decoration: BoxDecoration(
        color: AppColors().containerBackgroundColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColors().textColor.withOpacity(0.12),
        ),
      ),
      child: isMobile
          ? Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: _items(compact: true),
            )
          : IntrinsicHeight(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: _items(compact: false),
              ),
            ),
    );
  }

  List<Widget> _items({required bool compact}) {
    return [
      StatItem(count: '6+', label: 'Years of\nExperience', compact: compact),
      _divider(compact),
      StatItem(count: '20+', label: 'Apps\nshipped', compact: compact),
      _divider(compact),
      StatItem(count: '1M+', label: 'Users\nserved', compact: compact),
    ];
  }

  Widget _divider(bool compact) {
    return Container(
      height: compact ? 40 : 52,
      width: 1,
      margin: EdgeInsets.symmetric(horizontal: compact ? 8 : 28),
      color: AppColors().textColor.withOpacity(0.35),
    );
  }
}

class StatItem extends StatelessWidget {
  final String count;
  final String label;
  final bool compact;

  const StatItem({
    super.key,
    required this.count,
    required this.label,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          count,
          style: TextStyle(
            color: AppColors().secondaryColor,
            fontSize: compact ? 24 : 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: AppColors().whiteColor,
            fontSize: compact ? 12 : 14,
            fontWeight: FontWeight.w500,
            height: 1.25,
          ),
        ),
      ],
    );
  }
}
