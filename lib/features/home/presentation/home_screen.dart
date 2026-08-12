import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/theme/app_theme.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/ui.dart';
import '../../../routes/app_routes.dart';
import '../../compliments/compliment_sheet.dart';
import '../domain/profile.dart';
import 'bloc/home_bloc.dart';
import 'widgets/home_state_views.dart';
import 'widgets/home_top_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(
    bottom: false,
    child: Column(
      children: [
        HomeTopBar(
          onNotificationsTap: () =>
              Navigator.pushNamed(context, AppRoutes.notifications),
        ),
        Expanded(
          child: BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              if (state is HomeInitial || state is HomeLoading) {
                return const HomeLoadingView();
              }
              if (state is HomeFailure && state.profiles.isEmpty) {
                return HomeErrorView(message: state.message);
              }
              if (state.profiles.isEmpty) {
                return const HomeErrorView(message: 'No recommendations found');
              }
              return RefreshIndicator(
                color: AppColors.rose,
                onRefresh: () async {
                  context.read<HomeBloc>().add(const HomeRefreshed());
                  await context.read<HomeBloc>().stream.firstWhere(
                    (state) => state is! HomeRefreshing,
                  );
                },
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                  children: [
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height - 190,
                      child: SwipeDeck(
                        profiles: state.profiles,
                        index: state.index,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}

class SwipeDeck extends StatefulWidget {
  const SwipeDeck({super.key, required this.profiles, required this.index});
  final List<Profile> profiles;
  final int index;
  @override
  State<SwipeDeck> createState() => _SwipeDeckState();
}

class _SwipeDeckState extends State<SwipeDeck>
    with SingleTickerProviderStateMixin {
  Offset drag = Offset.zero;
  bool animating = false;
  bool openingProfile = false;
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
  )..addListener(() => setState(() {}));
  Animation<Offset>? flight;
  Profile get current => widget.profiles[widget.index % widget.profiles.length];
  Profile get next =>
      widget.profiles[(widget.index + 1) % widget.profiles.length];

  Future<void> openProfile() async {
    if (openingProfile || animating) return;
    openingProfile = true;
    setState(() => drag = Offset.zero);
    await Navigator.pushNamed(context, AppRoutes.profile, arguments: current);
    if (mounted) openingProfile = false;
  }

  void updateDrag(DragUpdateDetails details) {
    if (openingProfile || animating) return;
    setState(() => drag += details.delta);
    final isNaturalUpwardScroll =
        drag.dy < -10 && drag.dy.abs() > drag.dx.abs() * .55;
    if (isNaturalUpwardScroll) {
      openProfile();
    }
  }

  void end(DragEndDetails d) {
    final velocity = d.velocity.pixelsPerSecond;
    final isUpwardProfileGesture =
        (drag.dy < -18 && drag.dy.abs() > drag.dx.abs() * .7) ||
        (velocity.dy < -180 && velocity.dy.abs() > velocity.dx.abs() * .7);
    if (isUpwardProfileGesture) {
      openProfile();
      return;
    }
    final isHorizontalDismiss =
        (drag.dx.abs() > 90 && drag.dx.abs() > drag.dy.abs()) ||
        (velocity.dx.abs() > 650 &&
            velocity.dx.abs() > velocity.dy.abs() &&
            drag.dx.abs() > 20);
    if (isHorizontalDismiss) {
      final target = Offset(
        ((drag.dx == 0 ? velocity.dx : drag.dx).sign) *
            MediaQuery.sizeOf(context).width *
            1.5,
        drag.dy * 1.4,
      );
      flight = Tween(
        begin: drag,
        end: target,
      ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut));
      animating = true;
      controller.forward(from: 0).then((_) {
        if (!mounted) return;
        context.read<HomeBloc>().add(const ProfileDismissed());
        setState(() {
          drag = Offset.zero;
          animating = false;
        });
        controller.reset();
      });
    } else {
      setState(() => drag = Offset.zero);
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shown = animating ? flight!.value : drag;
    final progress = (shown.dx.abs() / 160).clamp(0.0, 1.0);
    return Stack(
      alignment: Alignment.center,
      children: [
        Transform.scale(
          scale: .94 + .06 * progress,
          child: Padding(
            padding: const EdgeInsets.only(top: 14),
            child: ProfileCard(profile: next),
          ),
        ),
        GestureDetector(
          onPanUpdate: updateDrag,
          onPanEnd: end,
          onTap: openProfile,
          child: Transform.translate(
            offset: shown,
            child: Transform.rotate(
              angle: shown.dx / 900,
              child: ProfileCard(profile: current, dragX: shown.dx),
            ),
          ),
        ),
      ],
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.profile, this.dragX = 0});
  final Profile profile;
  final double dragX;
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(AppRadii.profile),
    child: Stack(
      fit: StackFit.expand,
      children: [
        AppNetworkImage(url: profile.photo),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [.45, 1],
              colors: [Colors.transparent, Color(0xE6000000)],
            ),
          ),
        ),
        const Positioned(
          left: 14,
          top: 14,
          child: CircleIconButton(icon: Icons.history_rounded),
        ),
        const Positioned(
          right: 14,
          top: 14,
          child: CircleIconButton(icon: Icons.more_vert_rounded),
        ),
        if (dragX.abs() > 28)
          Positioned(
            top: 75,
            left: dragX < 0 ? 24 : null,
            right: dragX > 0 ? 24 : null,
            child: Transform.rotate(
              angle: dragX > 0 ? .15 : -.15,
              child: Opacity(
                opacity: (dragX.abs() / 100).clamp(0, 1),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: dragX > 0 ? AppColors.green : AppColors.rose,
                      width: 4,
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    dragX > 0 ? 'LIKE' : 'NOPE',
                    style: TextStyle(
                      color: dragX > 0 ? AppColors.green : AppColors.rose,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ),
          ),
        Positioned(
          left: 18,
          right: 18,
          bottom: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  StatusPill(
                    '${profile.match}% Match',
                    color: AppColors.blue,
                    dark: true,
                  ),
                  StatusPill(
                    '${profile.trust}% Trust',
                    color: AppColors.green,
                    dark: true,
                  ),
                  const StatusPill(
                    '~5m Reply',
                    color: AppColors.amber,
                    dark: true,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  if (profile.online)
                    Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: AppColors.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                  if (profile.online) const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      '${profile.name.split(' ').first} ${profile.age}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 27,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 7),
                  const Icon(Icons.verified, color: AppColors.rose, size: 20),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '●  ${profile.city} · ${profile.distance} km away',
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
              Text(
                '▣  ${profile.job} · ${profile.height}',
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
              const Text(
                '♥  Serious relationship',
                style: TextStyle(color: Colors.white, fontSize: 13),
              ),
            ],
          ),
        ),
        Positioned(
          right: 15,
          bottom: 20,
          child: FloatingActionButton.small(
            heroTag: null,
            backgroundColor: Colors.white,
            foregroundColor: AppColors.rose,
            onPressed: () => showComplimentSheet(context, subject: 'Prompt'),
            child: const Text('🌹', style: TextStyle(fontSize: 20)),
          ),
        ),
      ],
    ),
  );
}
