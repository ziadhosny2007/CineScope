import 'package:cinema_scope/core/helper/context_extension.dart';
import 'package:cinema_scope/features/app/view_model/app_section_cubit.dart';
import 'package:cinema_scope/features/home/presentation/view/screens/home.dart';
import 'package:cinema_scope/features/profile.dart';
import 'package:cinema_scope/features/search.dart';
import 'package:cinema_scope/features/watch_list.dart';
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

    // Initialize Home only.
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
        return Profile();
      default:
        return const SizedBox.shrink();
    }
  }

  void _changePage(int index) {
    setState(() {
      // Initialize the page only on its first visit.
      _pages[index] ??= _createPage(index);
    });

    context.read<BottomNavCubitCubit>().intent(GetIndx(index));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomNavCubitCubit, BottomNavCubitState>(
      builder: (context, state) {
        final int index = switch (state) {
          HomeState() => 0,
          SearchState() => 1,
          WatchListState() => 2,
          _ => 3,
        };

        return Scaffold(
          body: IndexedStack(
            index: index,
            children: _pages
                .map((page) => page ?? const SizedBox.shrink())
                .toList(),
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: index,
            onTap: _changePage,
            type: BottomNavigationBarType.fixed,
            backgroundColor: context.theme.hoverColor,
            selectedItemColor: context.theme.highlightColor,
            unselectedItemColor: context.theme.hintColor,
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
            showSelectedLabels: true,
            showUnselectedLabels: true,
            elevation: 8,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.house, size: 32),
                activeIcon: Icon(CupertinoIcons.house_fill, size: 32),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.search, size: 32),
                activeIcon: Icon(CupertinoIcons.search, size: 32),
                label: 'Search',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.heart, size: 32),
                activeIcon: Icon(CupertinoIcons.heart_fill, size: 32),
                label: 'WatchList',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.person, size: 32),
                activeIcon: Icon(CupertinoIcons.person_fill, size: 32),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}
