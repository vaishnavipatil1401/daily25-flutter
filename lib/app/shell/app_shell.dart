import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/services/shell_navigation_service.dart';
import '../../core/widgets/ui.dart';
import '../../features/date_now/date_now_screen.dart';
import '../../features/home/presentation/views/home_view.dart';
import '../../features/messages/messages_screen.dart';
import '../../features/shared/placeholder_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late final ShellNavigationService navigation;
  final pages = const [
    HomeScreen(),
    DateNowScreen(),
    PlaceholderScreen(title: 'Admirers', icon: Icons.favorite),
    MessagesScreen(),
    PlaceholderScreen(title: 'Events', icon: Icons.event_available),
  ];
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    navigation = context.read<ShellNavigationService>();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<int>(
    valueListenable: navigation.selectedIndex,
    builder: (context, index, _) => Scaffold(
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar: AppBottomNav(
        index: index,
        onChanged: navigation.selectTab,
      ),
    ),
  );
}
