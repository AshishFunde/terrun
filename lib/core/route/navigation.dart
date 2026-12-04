import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:lucide_icons/lucide_icons.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terrun/core/route/navigation/controller/bottom_navigation_controller.dart';
import 'package:terrun/core/theme/color.dart';
import 'package:terrun/featured/home/home_screen.dart';
import 'package:terrun/featured/profile/profile_screen.dart';
import 'package:terrun/featured/run/runscreen.dart';

class BottomNavigation extends ConsumerWidget {
  const BottomNavigation({super.key});

  static const List<Widget> _pages = [
    HomeScreen(),
    Center(child: Text('Explore Screen')),
    Runscreen(),
    Center(child: Text('Leaderboard Screen')),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(navigationProvider);

    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: _pages),

      bottomNavigationBar: Container(
        color: Colours.bottombackground,
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 80,
            child: Row(
              children: [
                _navItem(
                  ref: ref,
                  index: 0,
                  selectedIndex: selectedIndex,
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home,
                  label: 'Home',
                ),

                _navItem(
                  ref: ref,
                  index: 1,
                  selectedIndex: selectedIndex,
                  icon: Icons.map_outlined,
                  activeIcon: Icons.map,
                  label: 'Explore',
                ),

                _navItem(
                  ref: ref,
                  index: 2,
                  selectedIndex: selectedIndex,
                  icon: LucideIcons.footprints,
                  activeIcon: LucideIcons.footprints,
                  label: 'Run',
                ),

                _navItem(
                  ref: ref,
                  index: 3,
                  selectedIndex: selectedIndex,
                  icon: Icons.emoji_events_outlined,
                  activeIcon: Icons.emoji_events,
                  label: 'Leaderboard',
                ),

                _navItem(
                  ref: ref,
                  index: 4,
                  selectedIndex: selectedIndex,
                  icon: Icons.person_outline,
                  activeIcon: Icons.person,
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem({
    required WidgetRef ref,
    required int index,
    required int selectedIndex,
    required IconData icon,
    required IconData activeIcon,
    required String label,
  }) {
    final isSelected = selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          ref.read(navigationProvider.notifier).changeIndex(index);
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              height: 46,
              width: 46,
              decoration: BoxDecoration(
                color: isSelected ? Colours.primary : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isSelected ? activeIcon : icon,
                size: isSelected ? 30 : 25,
                color: isSelected ? Colors.black : Colors.grey,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w400,
                color: isSelected ? Colours.primary : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
