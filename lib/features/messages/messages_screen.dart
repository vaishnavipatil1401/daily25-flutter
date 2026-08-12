import 'package:flutter/material.dart';
import '../../app/theme/app_theme.dart';
import '../../core/widgets/ui.dart';
import '../../routes/app_routes.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});
  static const people = [
    (
      'Aanya, 25',
      'Can’t wait to see you tonight at the...',
      '2m',
      .95,
      '🎁 Gift unlocked!',
    ),
    ('Jordan, 27', 'Typing...', 'Now', .70, '18/25 for Premium Rose 🌹'),
    (
      'Marcus, 29',
      'That sounds like an amazing hobby! Ho...',
      '1h',
      .32,
      '5/25 · Deadline 14h ⏰',
    ),
    (
      'Elena, 23',
      'You: Hey! I’m heading over now.',
      '3h',
      .70,
      '22/25 for Silver Ring 💍',
    ),
    (
      'Rohan, 26',
      'Would Saturday work for you?',
      'Yesterday',
      .45,
      '11/25 for a Rose 🌹',
    ),
  ];
  @override
  Widget build(BuildContext context) => SafeArea(
    child: ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      children: [
        Row(
          children: [
            Text('Messages', style: Theme.of(context).textTheme.headlineMedium),
            const Spacer(),
            const CircleIconButton(icon: Icons.settings_outlined),
          ],
        ),
        const SizedBox(height: 12),
        const TextField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Search matches or messages',
            contentPadding: EdgeInsets.zero,
          ),
        ),
        const SizedBox(height: 16),
        const Row(
          children: [
            SectionLabel('New Matches'),
            Spacer(),
            Text(
              'See all →',
              style: TextStyle(fontSize: 12, color: AppColors.muted),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 76,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 6,
            separatorBuilder: (_, _) => const SizedBox(width: 14),
            itemBuilder: (_, i) => Column(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundImage: NetworkImage(
                        'https://i.pravatar.cc/150?img=${i + 12}',
                      ),
                    ),
                    if (i < 3)
                      Positioned(
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.rose,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            i == 0
                                ? 'NEW'
                                : i == 1
                                ? '🎁'
                                : '▣',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                Text(
                  ['Sarah', 'Ariya', 'Liam', 'Chloe', 'Dev', 'Mia'][i],
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 52,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: ['All', 'Unread', 'Online', 'Nearby', 'Date Invites']
                .asMap()
                .entries
                .map(
                  (e) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(e.value),
                      selected: e.key == 0,
                      selectedColor: AppColors.rose,
                      labelStyle: TextStyle(
                        color: e.key == 0 ? Colors.white : AppColors.ink,
                      ),
                      onSelected: (_) {},
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        ...people.asMap().entries.map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17),
              elevation: 1,
              child: InkWell(
                borderRadius: BorderRadius.circular(17),
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.conversation),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundImage: NetworkImage(
                              'https://i.pravatar.cc/150?img=${30 + e.key}',
                            ),
                          ),
                          const Positioned(
                            right: 0,
                            bottom: 1,
                            child: CircleAvatar(
                              radius: 5,
                              backgroundColor: AppColors.green,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  e.value.$1,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFE7EE),
                                    borderRadius: BorderRadius.circular(9),
                                  ),
                                  child: Text(
                                    '${82 + e.key * 3}% Match',
                                    style: const TextStyle(
                                      color: AppColors.roseDark,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  e.value.$3,
                                  style: const TextStyle(
                                    fontSize: 9,
                                    color: AppColors.muted,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              e.value.$2,
                              style: TextStyle(
                                fontSize: 12,
                                color: e.key == 1
                                    ? AppColors.rose
                                    : AppColors.muted,
                                fontWeight: e.key == 1
                                    ? FontWeight.w700
                                    : FontWeight.normal,
                              ),
                            ),
                            const SizedBox(height: 7),
                            Row(
                              children: [
                                Expanded(
                                  child: GradientProgress(value: e.value.$4),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  e.value.$5,
                                  style: TextStyle(
                                    fontSize: 9,
                                    color: e.key == 0
                                        ? AppColors.green
                                        : AppColors.muted,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
