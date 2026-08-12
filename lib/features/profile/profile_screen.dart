import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app/theme/app_theme.dart';
import '../../core/services/shell_navigation_service.dart';
import '../../core/widgets/app_network_image.dart';
import '../../core/widgets/ui.dart';
import '../../routes/app_routes.dart';
import '../compliments/compliment_sheet.dart';
import '../home/domain/profile.dart';
import '../home/presentation/widgets/home_top_bar.dart';
import 'presentation/widgets/profile_header.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final p = ModalRoute.of(context)?.settings.arguments as Profile?;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            HomeTopBar(
              onNotificationsTap: () =>
                  Navigator.pushNamed(context, AppRoutes.notifications),
            ),
            Expanded(
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                slivers: [
                  ProfileHeader(profile: p),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                    sliver: SliverList.list(
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            StatusPill(
                              '${p?.match ?? 92}% Match',
                              color: AppColors.blue,
                            ),
                            StatusPill(
                              '${p?.trust ?? 98}% Trust',
                              color: AppColors.green,
                            ),
                            const StatusPill(
                              '~5m Replies',
                              color: AppColors.amber,
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        const SectionLabel('About'),
                        const SizedBox(height: 10),
                        Text(
                          p?.bio ??
                              'Building products by day, planning my next trek by night. Looking for someone equally driven and equally curious.',
                          style: const TextStyle(fontSize: 15, height: 1.55),
                        ),
                        _RoseReaction(
                          onTap: () => showComplimentSheet(context),
                        ),
                        const SizedBox(height: 20),
                        const SectionLabel('The Basics'),
                        const SizedBox(height: 10),
                        const _InfoCard(
                          rows: [
                            (
                              'cake_outlined',
                              'Age',
                              '21 years old',
                              '19 feb 1999',
                            ),
                            ('straighten', 'Height', "5'5\" (165 cm)", ''),
                            (
                              'location_on_outlined',
                              'Lives in',
                              'Koregaon park',
                              'Pune, Maharashtra',
                            ),
                            (
                              'favorite_border',
                              'Love language',
                              'Compliment',
                              'Words of affirmation',
                            ),
                            (
                              'temple_buddhist_outlined',
                              'Religion',
                              'Hindu-Marathi',
                              '',
                            ),
                            (
                              'interests_outlined',
                              'Interested in',
                              'Women - Dating',
                              '',
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        const SectionLabel('Career & Ambition'),
                        const SizedBox(height: 10),
                        const _InfoCard(
                          rows: [
                            (
                              'school_outlined',
                              'Education',
                              'NIFT Pune',
                              'B. Des Fashion Design · 3rd year',
                            ),
                            (
                              'work_outline',
                              'Work as',
                              'Fashion Design',
                              'Freelance · 2 yrs exp',
                            ),
                            (
                              'auto_awesome',
                              'Work style',
                              'Creative · Hybrid',
                              '',
                            ),
                            (
                              'trending_up',
                              'Ambition level',
                              'HIGHLY DRIVEN',
                              '',
                            ),
                          ],
                          footerTitle: 'HER BIG DREAM',
                          footer:
                              'Launch her own sustainable Indian fashion label — handcrafted, slow fashion made with heart. Also wants to travel every fashion capital before 30.',
                        ),
                        const SizedBox(height: 20),
                        _Photo(
                          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=900',
                        ),
                        const SizedBox(height: 20),
                        const _PlainRow(
                          icon: Icons.nights_stay_outlined,
                          label: 'Sleep',
                          value: 'Night Owl',
                        ),
                        _RoseReaction(
                          onTap: () => showComplimentSheet(context),
                        ),
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: AppColors.rose,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: softShadow,
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'DATING GOAL',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Long-term, marriage-open',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                'No pressure, no timelines — just looking for the right person to build something real with.',
                                style: TextStyle(
                                  color: Colors.white,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        _Photo(
                          'https://images.unsplash.com/photo-1524250502761-1ac6f2e30d43?w=900',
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
      bottomNavigationBar: AppBottomNav(
        index: 0,
        onChanged: (index) {
          context.read<ShellNavigationService>().selectTab(index);
          Navigator.pop(context);
        },
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.rows, this.footerTitle, this.footer});
  final List<(String, String, String, String)> rows;
  final String? footerTitle, footer;
  static const icons = {
    'cake_outlined': Icons.cake_outlined,
    'straighten': Icons.straighten,
    'location_on_outlined': Icons.location_on_outlined,
    'favorite_border': Icons.favorite_border,
    'temple_buddhist_outlined': Icons.temple_buddhist_outlined,
    'interests_outlined': Icons.interests_outlined,
    'school_outlined': Icons.school_outlined,
    'work_outline': Icons.work_outline,
    'auto_awesome': Icons.auto_awesome,
    'trending_up': Icons.trending_up,
  };
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: softShadow,
    ),
    child: Column(
      children: [
        for (final row in rows) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                Icon(icons[row.$1], color: AppColors.roseDark, size: 19),
                const SizedBox(width: 11),
                Text(row.$2, style: const TextStyle(color: AppColors.muted)),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      row.$3,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    if (row.$4.isNotEmpty)
                      Text(
                        row.$4,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.muted,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          if (row != rows.last) const Divider(height: 1),
        ],
        if (footer != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 12, 0, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionLabel(footerTitle!),
                const SizedBox(height: 8),
                Text(footer!, style: const TextStyle(height: 1.45)),
              ],
            ),
          ),
      ],
    ),
  );
}

class _PlainRow extends StatelessWidget {
  const _PlainRow({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label, value;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Row(
      children: [
        Icon(icon, color: AppColors.roseDark),
        const SizedBox(width: 12),
        Text(label),
        const Spacer(),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    ),
  );
}

class _RoseReaction extends StatelessWidget {
  const _RoseReaction({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerRight,
    child: IconButton.filledTonal(
      onPressed: onTap,
      icon: const Text('🌹'),
      style: IconButton.styleFrom(backgroundColor: Colors.white),
    ),
  );
}

class _Photo extends StatelessWidget {
  const _Photo(this.url);
  final String url;
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(18),
    child: AspectRatio(aspectRatio: 1.08, child: AppNetworkImage(url: url)),
  );
}
