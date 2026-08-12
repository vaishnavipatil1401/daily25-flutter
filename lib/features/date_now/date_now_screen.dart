import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';
import '../../core/widgets/app_network_image.dart';
import '../../core/widgets/ui.dart';

class DateNowScreen extends StatefulWidget {
  const DateNowScreen({super.key});
  @override
  State<DateNowScreen> createState() => _DateNowScreenState();
}

class _DateNowScreenState extends State<DateNowScreen> {
  int tab = 0;
  @override
  Widget build(BuildContext context) => SafeArea(
    bottom: false,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
      child: Column(
        children: [
          Row(
            children: [
              const Text.rich(
                TextSpan(
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                  children: [
                    TextSpan(text: 'Date '),
                    TextSpan(
                      text: 'Now',
                      style: TextStyle(color: AppColors.rose),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () {},
                style: FilledButton.styleFrom(backgroundColor: AppColors.rose),
                icon: const Icon(Icons.calendar_today, size: 15),
                label: const Text('My Plans  2'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: ['Today', 'Tomorrow', 'Weekend']
                .asMap()
                .entries
                .map(
                  (e) => Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: e.key < 2 ? 8 : 0),
                      child: ChoiceChip(
                        label: SizedBox(
                          width: double.infinity,
                          child: Text(e.value, textAlign: TextAlign.center),
                        ),
                        selected: tab == e.key,
                        selectedColor: const Color(0xFFFFE8EF),
                        side: BorderSide(
                          color: tab == e.key ? AppColors.rose : AppColors.line,
                        ),
                        onSelected: (_) => setState(() => tab = e.key),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const AppNetworkImage(
                    url:
                        'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=1400&q=90',
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [.4, 1],
                        colors: [Colors.transparent, Color(0xE5000000)],
                      ),
                    ),
                  ),
                  const Positioned(
                    left: 14,
                    top: 15,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        StatusPill(
                          'Live · Olive Bar, Mahalaxmi',
                          color: AppColors.green,
                          dark: true,
                        ),
                        SizedBox(height: 7),
                        StatusPill('↑ 3.4 km away', dark: true),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 14,
                    right: 14,
                    bottom: 14,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Wrap(
                          spacing: 6,
                          children: [
                            StatusPill(
                              '▣ TODAY',
                              color: AppColors.rose,
                              dark: true,
                            ),
                            StatusPill('◷ 8:30 PM', dark: true),
                            StatusPill('♧ Dinner', dark: true),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Pasta & Honest Chats',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const Text(
                          'Foodie looking for a dinner buddy 🍝',
                          style: TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 9),
                        const Wrap(
                          spacing: 6,
                          children: [
                            StatusPill('💜 88% match', dark: true),
                            StatusPill('👥 Just 1', dark: true),
                            StatusPill("🤝 I’ll pay", dark: true),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.black38,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Row(
                            children: [
                              CircleAvatar(
                                radius: 23,
                                backgroundImage: NetworkImage(
                                  'https://i.pravatar.cc/150?img=47',
                                ),
                              ),
                              SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Ananya, 25 ✓',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    'she/her · Foodie',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                              Spacer(),
                              Text(
                                'Profile →',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 52),
                    backgroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.close),
                  label: const Text('Skip'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 52),
                    backgroundColor: AppColors.rose,
                  ),
                  icon: const Icon(Icons.calendar_today, size: 17),
                  label: const Text('Request Date'),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
