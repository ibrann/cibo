import 'package:flutter/material.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/floating_nav_bar.dart';
import '../chat/support_chat_screen.dart';
import '../explore/explore_map_screen.dart';
import '../gear_kit/my_gear_kit_screen.dart';
import '../home/home_discovery_screen.dart';
import '../trips/trip_planner_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  bool _showExploreMap = false;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final tab = state.activeTabIndex;
    final showBottomNav = tab != 3; // Full-screen chat matches UI mockup

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: Stack(
        children: [
          IndexedStack(
            index: tab,
            children: [
              _showExploreMap
                  ? ExploreMapScreen(
                      onBackToHome: () =>
                          setState(() => _showExploreMap = false),
                    )
                  : HomeDiscoveryScreen(
                      onOpenExplore: () =>
                          setState(() => _showExploreMap = true),
                    ),
              const MyGearKitScreen(),
              const TripPlannerScreen(),
              const SupportChatScreen(),
            ],
          ),
          if (showBottomNav)
            Align(
              alignment: Alignment.bottomCenter,
              child: SafeArea(
                top: false,
                child: FloatingNavBar(
                  currentIndex: tab,
                  onTap: (index) {
                    if (index == 0 && tab == 0) {
                      setState(() => _showExploreMap = !_showExploreMap);
                    } else {
                      state.setTab(index);
                    }
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
