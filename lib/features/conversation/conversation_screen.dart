import 'package:flutter/material.dart';
import '../../app/theme/app_theme.dart';
import '../../core/widgets/ui.dart';

class ConversationScreen extends StatelessWidget {
  const ConversationScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                CircleIconButton(
                  icon: Icons.chevron_left,
                  onTap: () => Navigator.pop(context),
                ),
                const SizedBox(width: 8),
                const Stack(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: NetworkImage(
                        'https://i.pravatar.cc/150?img=47',
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: CircleAvatar(
                        radius: 5,
                        backgroundColor: AppColors.green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 8),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Aanya',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        SizedBox(width: 5),
                        StatusPill(
                          'PLATINUM',
                          color: AppColors.amber,
                          dark: true,
                        ),
                      ],
                    ),
                    Text(
                      '● Online',
                      style: TextStyle(color: AppColors.green, fontSize: 11),
                    ),
                  ],
                ),
                const Spacer(),
                const CircleIconButton(icon: Icons.call_outlined),
                const SizedBox(width: 6),
                const CircleIconButton(icon: Icons.videocam_outlined),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const Row(
                  children: [
                    Text(
                      'RELATIONSHIP PROGRESS',
                      style: TextStyle(
                        fontSize: 10,
                        color: AppColors.muted,
                        letterSpacing: 1,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'LEVEL 5',
                      style: TextStyle(fontSize: 10, color: AppColors.rose),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                const GradientProgress(value: .72),
                const SizedBox(height: 7),
                Row(
                  children: [
                    const Icon(
                      Icons.emoji_events_outlined,
                      size: 14,
                      color: AppColors.amber,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Milestone reached: ',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                    const Text(
                      'Premium Badge unlocked',
                      style: TextStyle(color: AppColors.rose, fontSize: 10),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 26),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              children: const [
                StatusPill('🎁 Gifts  12', color: AppColors.rose),
                SizedBox(width: 8),
                StatusPill('💬 Compliments'),
                SizedBox(width: 8),
                StatusPill('📅 Date Invites  3'),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xFFFFC4D3)),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '🛡 Meet at the venue · your exact location stays private.',
                        style: TextStyle(fontSize: 11, color: AppColors.muted),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        height: 82,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF7F9),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.location_on,
                                color: AppColors.rose,
                                size: 34,
                              ),
                              Text(
                                '📍 Blue Tokai',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton(
                              onPressed: () {},
                              child: const Text('Add to calendar'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {},
                              child: const Text('Get directions'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  child: Center(child: StatusPill('TODAY')),
                ),
                const Center(
                  child: Text(
                    'You reacted to Aanya’s About',
                    style: TextStyle(fontSize: 10, color: AppColors.muted),
                  ),
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 250),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.rose,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: const Text(
                      "If you're as fun in person as your profile, I'm in.",
                      style: TextStyle(color: Colors.white, height: 1.4),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(17),
                    boxShadow: softShadow,
                  ),
                  child: const Row(
                    children: [
                      Text('🌹', style: TextStyle(fontSize: 30)),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Rose',
                              style: TextStyle(fontWeight: FontWeight.w800),
                            ),
                            Text(
                              '🪙 10 coins',
                              style: TextStyle(
                                color: AppColors.rose,
                                fontSize: 11,
                              ),
                            ),
                            Text(
                              'A little something to brighten your day 🌹',
                              style: TextStyle(
                                fontStyle: FontStyle.italic,
                                fontSize: 11,
                                color: AppColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      StatusPill('SENT'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const CircleIconButton(icon: Icons.add),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: 'Message Aanya...',
                      suffixIcon: Icon(Icons.mic_none),
                      contentPadding: EdgeInsets.symmetric(horizontal: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: () {},
                  icon: const Icon(Icons.send),
                  style: IconButton.styleFrom(backgroundColor: AppColors.rose),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
