import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/exp_utils.dart';

class ExpBar extends StatefulWidget {
  final int exp;
  final int level;

  const ExpBar({required this.exp, required this.level, super.key});

  @override
  State<ExpBar> createState() => _ExpBarState();
}

class _ExpBarState extends State<ExpBar> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _animation = Tween<double>(
      begin: 0,
      end: getExpProgress(widget.level, widget.exp),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void didUpdateWidget(ExpBar old) {
    super.didUpdateWidget(old);
    if (old.exp != widget.exp) {
      _animation = Tween<double>(
        begin: getExpProgress(old.level, old.exp),
        end: getExpProgress(widget.level, widget.exp),
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nextExp = expForNextLevel(widget.exp);
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Lv ${widget.level}',
                style: const TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w700),
              ),
              Text(
                '${widget.exp} / $nextExp EXP',
                style: const TextStyle(color: AppColors.textTertiary, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: _animation.value,
              backgroundColor: AppColors.surface3,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }
}
