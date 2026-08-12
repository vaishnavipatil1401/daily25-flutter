import 'package:flutter/material.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/ui.dart';
import '../../../compliments/compliment_sheet.dart';
import '../../../home/domain/profile.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.profile});

  final Profile? profile;

  @override
  Widget build(BuildContext context) {
    final name = profile?.name.split(' ').first ?? 'Ishita';
    return SliverPersistentHeader(
      pinned: true,
      delegate: _ProfileHeaderDelegate(
        minHeight: 170,
        maxHeight: 305,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppNetworkImage(
              url:
                  profile?.photo ??
                  'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=900',
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                ),
              ),
            ),
            const Positioned(
              left: 14,
              top: 12,
              child: CircleIconButton(icon: Icons.history_rounded, size: 38),
            ),
            const Positioned(
              right: 14,
              top: 12,
              child: CircleIconButton(icon: Icons.more_vert_rounded, size: 38),
            ),
            Positioned(
              left: 18,
              right: 18,
              bottom: 18,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 6,
                    children: [
                      StatusPill(
                        '${profile?.match ?? 77}% Match',
                        dark: true,
                        color: AppColors.blue,
                      ),
                      StatusPill(
                        '${profile?.trust ?? 98}% Trust',
                        dark: true,
                        color: AppColors.green,
                      ),
                      const StatusPill(
                        '~5m Reply',
                        dark: true,
                        color: AppColors.amber,
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  Text(
                    '$name ${profile?.age ?? 22}  ✓',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    '${profile?.city ?? 'Hyderabad'} · ${profile?.distance ?? 5} km away',
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 15,
              bottom: 18,
              child: FloatingActionButton.small(
                heroTag: null,
                backgroundColor: Colors.white,
                foregroundColor: AppColors.rose,
                onPressed: () =>
                    showComplimentSheet(context, subject: 'Prompt'),
                child: const Text('🌹', style: TextStyle(fontSize: 20)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeaderDelegate extends SliverPersistentHeaderDelegate {
  const _ProfileHeaderDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  final double minHeight;
  final double maxHeight;
  final Widget child;

  @override
  double get minExtent => minHeight;
  @override
  double get maxExtent => maxHeight;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final progress = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);
    return Material(
      elevation: overlapsContent ? 3 : 0,
      color: AppColors.blush,
      child: ClipRRect(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(24 - progress * 8),
        ),
        child: child,
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _ProfileHeaderDelegate oldDelegate) =>
      minHeight != oldDelegate.minHeight ||
      maxHeight != oldDelegate.maxHeight ||
      child != oldDelegate.child;
}
