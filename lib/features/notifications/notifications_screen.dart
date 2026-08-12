import 'package:flutter/material.dart';
import '../../app/theme/app_theme.dart';
import '../../core/widgets/ui.dart';
import '../../routes/app_routes.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  static const items = [
    (
      'Dev, 27',
      'sent you a Rose',
      '“Your trekking photos sold me — let’s swap trail stories.”',
      '12 min ago',
      'View profile',
      '🌹',
    ),
    (
      'Arjun, 28',
      'complimented your About',
      '“Equally driven and equally curious — that line got me.”',
      '3 h ago',
      '',
      '💬',
    ),
    (
      'Aanya, 25',
      'It’s a match!',
      'You both liked each other. Say hello before the spark fades.',
      '40 min ago',
      'Send a message',
      '✓',
    ),
    (
      'Elena, 23',
      'sent you a message',
      '“Haha okay that café pick was elite. When are you free?”',
      '1 h ago',
      '',
      '💬',
    ),
    (
      'Kabir',
      'approved your date request',
      'Coffee at Blue Tokai · Today, 7:00 PM · Koregaon Park',
      '2 h ago',
      'Open chat',
      '📅',
    ),
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 20),
        children: [
          Row(
            children: [
              CircleIconButton(
                icon: Icons.chevron_left,
                onTap: () => Navigator.pop(context),
              ),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Notifications',
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
                  ),
                  Text(
                    '9 new updates',
                    style: TextStyle(fontSize: 10, color: AppColors.muted),
                  ),
                ],
              ),
              const Spacer(),
              const Text(
                'Mark all read',
                style: TextStyle(color: AppColors.rose, fontSize: 12),
              ),
            ],
          ),
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children:
                  ['All  56', 'Likes & roses', 'Matches', 'Gifts', 'Dates']
                      .asMap()
                      .entries
                      .map(
                        (e) => Padding(
                          padding: const EdgeInsets.only(right: 7),
                          child: ChoiceChip(
                            label: Text(e.value),
                            selected: e.key == 0,
                            selectedColor: AppColors.ink,
                            labelStyle: TextStyle(
                              color: e.key == 0 ? Colors.white : AppColors.ink,
                              fontSize: 11,
                            ),
                            onSelected: (_) {},
                          ),
                        ),
                      )
                      .toList(),
            ),
          ),
          const SectionLabel('Today'),
          const SizedBox(height: 10),
          ...items.asMap().entries.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(17),
                  border: Border.all(
                    color: e.key == 0 || e.key > 1
                        ? const Color(0xFFFFD6E1)
                        : AppColors.line,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundImage: NetworkImage(
                            'https://i.pravatar.cc/150?img=${20 + e.key}',
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: CircleAvatar(
                            radius: 9,
                            backgroundColor: e.key == 2
                                ? AppColors.green
                                : AppColors.rose,
                            child: Text(
                              e.value.$6,
                              style: const TextStyle(fontSize: 8),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                color: AppColors.ink,
                                fontSize: 12,
                              ),
                              children: [
                                TextSpan(
                                  text: '${e.value.$1} ',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                TextSpan(text: e.value.$2),
                              ],
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            e.value.$3,
                            style: const TextStyle(
                              color: AppColors.muted,
                              fontSize: 11,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            e.value.$4,
                            style: const TextStyle(
                              color: AppColors.muted,
                              fontSize: 9,
                            ),
                          ),
                          if (e.value.$5.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            FilledButton(
                              onPressed: () =>
                                  e.value.$5.contains('message') ||
                                      e.value.$5.contains('chat')
                                  ? Navigator.pushNamed(
                                      context,
                                      AppRoutes.conversation,
                                    )
                                  : null,
                              style: FilledButton.styleFrom(
                                minimumSize: const Size(0, 32),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                ),
                                backgroundColor: AppColors.rose,
                              ),
                              child: Text(
                                e.value.$5,
                                style: const TextStyle(fontSize: 11),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (e.key == 0 || e.key > 1)
                      const CircleAvatar(
                        radius: 4,
                        backgroundColor: AppColors.rose,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
