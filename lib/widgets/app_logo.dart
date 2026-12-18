import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool showText;
  final String? subtitle;
  final Color? titleColor;

  const AppLogo({
    super.key,
    this.size = 72,
    this.showText = true,
    this.subtitle,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0D9488), Color(0xFF059669)],
            ),
            borderRadius: BorderRadius.circular(size * 0.28),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0D9488).withValues(alpha: 0.28),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.favorite_rounded,
                size: size * 0.56,
                color: Colors.white.withValues(alpha: 0.24),
              ),
              Icon(
                Icons.monitor_heart_rounded,
                size: size * 0.52,
                color: Colors.white,
              ),
            ],
          ),
        ),
        if (showText) ...[
          const SizedBox(height: 14),
          Text(
            'SehatKu',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
              color: titleColor ?? const Color(0xFF0F172A),
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: (titleColor ?? const Color(0xFF475569)).withValues(
                  alpha: titleColor != null ? 0.85 : 1,
                ),
              ),
            ),
          ],
        ],
      ],
    );
  }
}

