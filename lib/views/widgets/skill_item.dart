import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:visibility_detector/visibility_detector.dart';

class SkillItem extends StatefulWidget {
  final String skillName;
  final String iconPath;

  const SkillItem({
    super.key,
    required this.skillName,
    required this.iconPath,
  });

  @override
  State<SkillItem> createState() => _SkillItemState();
}

class _SkillItemState extends State<SkillItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  bool _hasAnimated = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onVisibilityChanged(VisibilityInfo info) {
    if (!_hasAnimated && info.visibleFraction > 0.2) {
      _controller.forward();
      _hasAnimated = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.skillName),
      onVisibilityChanged: _onVisibilityChanged,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Container(
            width: 140,
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors().containerBackgroundColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors().textColor.withOpacity(0.15),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 64,
                  width: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors().primaryColor,
                    border: Border.all(
                      color: AppColors().secondaryColor.withOpacity(0.45),
                      width: 1.5,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: SvgPicture.asset(
                    widget.iconPath,
                    height: 28,
                    width: 28,
                    colorFilter: ColorFilter.mode(
                      AppColors().whiteColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  widget.skillName,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors().whiteColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
