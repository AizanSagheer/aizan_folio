import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:visibility_detector/visibility_detector.dart';

/// Figma-style circular skill ring with icon + percentage.
class SkillItem extends StatefulWidget {
  final String skillName;
  final String iconPath;
  final double percentage;

  const SkillItem({
    super.key,
    required this.skillName,
    required this.iconPath,
    required this.percentage,
  });

  @override
  State<SkillItem> createState() => _SkillItemState();
}

class _SkillItemState extends State<SkillItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _hasAnimated = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _animation = Tween<double>(begin: 0, end: widget.percentage).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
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
    return SizedBox(
      width: 160,
      child: VisibilityDetector(
        key: Key(widget.skillName),
        onVisibilityChanged: _onVisibilityChanged,
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Column(
              children: [
                SizedBox(
                  height: 120,
                  width: 120,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        height: 120,
                        width: 120,
                        child: CircularProgressIndicator(
                          value: _animation.value / 100,
                          strokeWidth: 5,
                          backgroundColor: const Color(0x33FFFFFF),
                          color: AppColors().secondaryColor,
                        ),
                      ),
                      SvgPicture.asset(
                        widget.iconPath,
                        height: 40,
                        width: 40,
                        colorFilter: ColorFilter.mode(
                          AppColors().textMuted,
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (bounds) =>
                      AppColors().accentGradient.createShader(bounds),
                  child: Text(
                    '${_animation.value.toInt()}%',
                    style: TextStyle(
                      color: AppColors().whiteColor,
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.skillName,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors().textMuted,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
