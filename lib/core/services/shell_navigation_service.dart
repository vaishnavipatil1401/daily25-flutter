import 'package:flutter/foundation.dart';

class ShellNavigationService {
  final ValueNotifier<int> selectedIndex = ValueNotifier<int>(0);

  void selectTab(int index) {
    if (selectedIndex.value != index) selectedIndex.value = index;
  }

  void dispose() => selectedIndex.dispose();
}
