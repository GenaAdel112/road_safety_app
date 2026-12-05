import 'package:flutter/material.dart';
import 'package:road_safety_app/screens/community/community_screen.dart';
import 'package:road_safety_app/screens/dashboard/dashboard_screen.dart';
import 'package:road_safety_app/screens/map/main_map_screen.dart';
import 'package:road_safety_app/screens/profile/profile_screen.dart';
import 'package:road_safety_app/state/app_state.dart';
import 'package:road_safety_app/widgets/road_safety_app_bar.dart';
import 'package:road_safety_app/widgets/road_safety_bottom_nav.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key, this.initialTabIndex = 0});

  final int initialTabIndex;

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  bool _appliedInitialTab = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_appliedInitialTab) {
      _appliedInitialTab = true;
      if (widget.initialTabIndex != 0) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            AppStateScope.of(context).setTabIndex(widget.initialTabIndex);
          }
        });
      }
    }
  }

  static const List<Widget> _tabs = [
    CommunityScreen(),
    MainMapScreen(),
    DashboardScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final currentIndex = appState.currentTabIndex;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const RoadSafetyAppBar(),
            Expanded(
              child: IndexedStack(
                index: currentIndex,
                children: _tabs,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: RoadSafetyBottomNav(
          currentIndex: currentIndex,
          onTap: appState.setTabIndex,
        ),
      ),
    );
  }
}
