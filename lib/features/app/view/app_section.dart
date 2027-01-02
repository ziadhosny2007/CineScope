import 'package:cinema_scope/features/app/view_model/app_section_cubit.dart';
import 'package:cinema_scope/features/home/presentation/view/screens/home.dart';
import 'package:cinema_scope/features/profile/presentation/view/screens/profile_screen.dart';
import 'package:cinema_scope/features/search.dart';
import 'package:cinema_scope/features/watchList/presentation/view/screens/watch_list.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppSection extends StatelessWidget {
  const AppSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BottomNavCubitCubit()..intent(GetIndx(0)),
      child: const AppSectionView(),
    );
  }
}

class AppSectionView extends StatefulWidget {
  const AppSectionView({super.key});

  @override
  State<AppSectionView> createState() => _AppSectionViewState();
}

class _AppSectionViewState extends State<AppSectionView> {
  final List<Widget?> _pages = List.filled(4, null);

  @override
  void initState() {
    super.initState();
    _pages[0] = Home();
  }

  Widget _createPage(int index) {
    switch (index) {
      case 0:
        return Home();
      case 1:
        return Search();
      case 2:
        return WatchList();
      case 3:
        return ProfileScreen();
      default:
        return const SizedBox.shrink();
    }
  }

  void _changePage(int index) {
    if (_pages[index] == null) {
      setState(() {
        _pages[index] = _createPage(index);
      });
    }

    context.read<BottomNavCubitCubit>().intent(GetIndx(index));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final background = theme.scaffoldBackgroundColor;
    final surface = theme.hoverColor;
    final accent = theme.highlightColor;
    final muted = theme.hintColor;

    return BlocBuilder<BottomNavCubitCubit, BottomNavCubitState>(
      builder: (context, state) {
        final int index = switch (state) {
          HomeState() => 0,
          SearchState() => 1,
          WatchListState() => 2,
          _ => 3,
        };

        return Scaffold(
          backgroundColor: background,
          extendBody: true,

          body: IndexedStack(
            index: index,
            children: _pages
                .map((page) => page ?? const SizedBox.shrink())
                .toList(),
          ),

          bottomNavigationBar: SafeArea(
            minimum: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: Container(
              height: 76,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(26),
                border: Border.all(
                  color: accent.withValues(alpha: 0.12),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  _NavItem(
                    icon: CupertinoIcons.house,
                    activeIcon: CupertinoIcons.house_fill,
                    label: 'Home',
                    selected: index == 0,
                    accent: accent,
                    muted: muted,
                    onTap: () => _changePage(0),
                  ),
                  _NavItem(
                    icon: CupertinoIcons.search,
                    activeIcon: CupertinoIcons.search,
                    label: 'Search',
                    selected: index == 1,
                    accent: accent,
                    muted: muted,
                    onTap: () => _changePage(1),
                  ),
                  _NavItem(
                    icon: CupertinoIcons.bookmark,
                    activeIcon: CupertinoIcons.bookmark_fill,
                    label: 'Watchlist',
                    selected: index == 2,
                    accent: accent,
                    muted: muted,
                    onTap: () => _changePage(2),
                  ),
                  _NavItem(
                    icon: CupertinoIcons.person,
                    activeIcon: CupertinoIcons.person_fill,
                    label: 'Profile',
                    selected: index == 3,
                    accent: accent,
                    muted: muted,
                    onTap: () => _changePage(3),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final Color accent;
  final Color muted;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.accent,
    required this.muted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: selected
                  ? accent.withValues(alpha: 0.13)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(scale: animation, child: child);
                  },
                  child: Icon(
                    selected ? activeIcon : icon,
                    key: ValueKey(selected),
                    size: 24,
                    color: selected ? accent : muted,
                  ),
                ),
                const SizedBox(height: 4),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: TextStyle(
                    fontSize: selected ? 11 : 10,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? accent : muted,
                  ),
                  child: Text(label),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
