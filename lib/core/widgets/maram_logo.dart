import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class MaramLogo extends StatelessWidget {
  const MaramLogo({
    super.key,
    this.size = 44,
    this.showWordmark = true,
    this.light = false,
  });

  final double size;
  final bool showWordmark;

  /// نسخة فاتحة للاستخدام فوق الخلفيات الملوّنة.
  final bool light;

  @override
  Widget build(BuildContext context) {
    final mark = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.32),
        gradient: light ? null : AppColors.brand,
        color: light ? Colors.white : null,
        boxShadow: [
          BoxShadow(
            color: AppColors.violet.withAlpha(light ? 60 : 90),
            blurRadius: size * 0.4,
            offset: Offset(0, size * 0.12),
          ),
        ],
      ),
      child: Text(
        'م',
        style: TextStyle(
          fontSize: size * 0.66,
          fontWeight: FontWeight.w900,
          height: 1,
          color: light ? AppColors.violet : Colors.white,
        ),
      ),
    );

    if (!showWordmark) return mark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        SizedBox(width: size * 0.28),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'مرام',
              style: TextStyle(
                fontSize: size * 0.5,
                fontWeight: FontWeight.w900,
                height: 1.1,
                color: light ? Colors.white : null,
              ),
            ),
            Text(
              'MARAM',
              style: TextStyle(
                fontSize: size * 0.2,
                letterSpacing: size * 0.07,
                fontWeight: FontWeight.w700,
                height: 1.1,
                color: light ? Colors.white70 : AppColors.violet,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
