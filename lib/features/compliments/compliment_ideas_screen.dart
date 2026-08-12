import 'package:flutter/material.dart';
import '../../app/theme/app_theme.dart';

class ComplimentIdeasScreen extends StatefulWidget {
  const ComplimentIdeasScreen({super.key});
  @override
  State<ComplimentIdeasScreen> createState() => _ComplimentIdeasScreenState();
}

class _ComplimentIdeasScreenState extends State<ComplimentIdeasScreen> {
  int category = 3;
  final ideas = const [
    "Not gonna lie, your smile stopped my scroll 😍",
    "You're trouble, I can already tell — the good kind.",
    "If you're as fun in person as your profile, I'm in.",
    "I think we'd make a dangerously good team ☕➡️🍷",
    "You've got a vibe I can't quite look away from.",
    "Coffee, you, and good conversation — when's good for you?",
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFFE7F1), Color(0xFFE8ECFF)],
              ),
            ),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton.filledTonal(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.chevron_left),
                  ),
                ),
                const Icon(Icons.chat_bubble_outline, size: 52),
                const SizedBox(height: 8),
                const Text(
                  'Compliment Ideas',
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800),
                ),
                const Text(
                  'pick one to make a great first impression',
                  style: TextStyle(color: AppColors.muted),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 58,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(10),
              itemCount: 5,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final labels = [
                  'Sweet',
                  'Playful',
                  'Admiring',
                  'Flirty',
                  'Funny',
                ];
                return ChoiceChip(
                  label: Text(labels[i]),
                  selected: category == i,
                  selectedColor: AppColors.rose,
                  labelStyle: TextStyle(
                    color: category == i ? Colors.white : AppColors.ink,
                  ),
                  onSelected: (_) => setState(() => category = i),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(14, 4, 14, 24),
              itemCount: ideas.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (_, i) => Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => Navigator.pop(context, ideas[i]),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(ideas[i]),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
