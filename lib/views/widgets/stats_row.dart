import 'package:material_ui/material_ui.dart';
import '../../utils/colors.dart';

class StatsRow extends StatelessWidget {
  final bool isMobile;

  const StatsRow({super.key, this.isMobile = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 14 : 24,
        horizontal: isMobile ? 12 : 24,
      ),
      decoration: BoxDecoration(
        color: AppColors().containerBackgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: StatItem(
              count: '6+',
              label: isMobile ? 'Years' : 'Years experience',
              compact: isMobile,
            ),
          ),
          _divider(isMobile),
          Expanded(
            child: StatItem(
              count: '20+',
              label: isMobile ? 'Apps' : 'Apps shipped',
              compact: isMobile,
            ),
          ),
          _divider(isMobile),
          Expanded(
            child: StatItem(
              count: '500K+',
              label: isMobile ? 'Users' : 'Active users',
              compact: isMobile,
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider(bool compact) {
    return Container(
      height: compact ? 40 : 56,
      width: 1,
      margin: EdgeInsets.symmetric(horizontal: compact ? 6 : 20),
      color: AppColors().textMuted,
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
            fontSize: compact ? 20 : 24,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.7,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: AppColors().textLight,
            fontSize: compact ? 12 : 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}
