import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.fallbackIcon = Icons.person,
  });

  final String url;
  final BoxFit fit;
  final AlignmentGeometry alignment;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) => Image.network(
    url,
    fit: fit,
    alignment: alignment,
    // Random User exposes only a small `picture.large`. Medium filtering
    // preserves a little more edge detail when the portrait fills the card.
    filterQuality: FilterQuality.medium,
    isAntiAlias: true,
    gaplessPlayback: true,
    frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
      if (wasSynchronouslyLoaded) return child;
      return AnimatedOpacity(
        opacity: frame == null ? 0 : 1,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        child: child,
      );
    },
    loadingBuilder: (context, child, progress) {
      if (progress == null) return child;
      return Container(
        color: AppColors.line,
        alignment: Alignment.center,
        child: const SizedBox.square(
          dimension: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.rose,
          ),
        ),
      );
    },
    errorBuilder: (_, error, stackTrace) => Container(
      color: const Color(0xFFB8A8C6),
      alignment: Alignment.center,
      child: Icon(fallbackIcon, size: 72, color: Colors.white54),
    ),
  );
}
