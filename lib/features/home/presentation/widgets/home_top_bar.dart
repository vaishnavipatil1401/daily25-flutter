import 'package:flutter/material.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/widgets/ui.dart';

class HomeTopBar extends StatelessWidget {
  const HomeTopBar({super.key, required this.onNotificationsTap});

  final VoidCallback onNotificationsTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
    child: Row(
      children: [
        const CircleIconButton(icon: Icons.menu_rounded),
        const Spacer(),
        const StatusPill('Daily 25', color: AppColors.rose),
        const SizedBox(width: 10),
        const CircleIconButton(icon: Icons.bolt_outlined),
        const SizedBox(width: 8),
        const CircleIconButton(icon: Icons.tune_rounded),
        const SizedBox(width: 8),
        CircleIconButton(
          icon: Icons.notifications_none_rounded,
          badge: true,
          onTap: onNotificationsTap,
        ),
      ],
    ),
  );
}
