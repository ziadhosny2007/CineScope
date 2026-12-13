import 'dart:async';

import 'package:cinema_scope/core/context_extension.dart';
import 'package:cinema_scope/core/routes/app_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_toggle_switch/flutter_toggle_switch.dart';
import 'package:go_router/go_router.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final name = FirebaseAuth.instance.currentUser?.displayName;
  late final StreamSubscription<User?> _authSub;

  @override
  void initState() {
    super.initState();
    _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (!mounted) return;
      if (user == null) context.go(AppRouter.login);
    });
  }

  @override
  void dispose() {
    _authSub.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  mainAxisAlignment: .spaceBetween,

                  children: [
                    Column(
                      crossAxisAlignment: .start,

                      children: [
                        Text(
                          "Welcome ${name ?? ""}",
                          style: context.theme.textTheme.titleSmall,
                        ),
                        5.verticalSpace,
                        Text(
                          "What’s your scene?",
                          style: context.theme.textTheme.titleMedium?.copyWith(
                            fontSize: 25,
                          ),
                        ),
                      ],
                    ),
                    ClipOval(
                      child: Image.asset(
                        "assets/images/o3.jpg",
                        width: 44,
                        height: 44,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
                8.verticalSpace,
                FlutterToggle(
                  initialLabelIndex: 0, // كان 1
                  totalSwitches: 2, // كان 3
                  labels: const ['Movies', 'TV Shows'],
                  semanticLabels: const ['Movies', 'TV shows'],
                  icons: const [Icons.movie, Icons.tv],
                  minWidth: 330.w,
                  minHeight: 80.h,
                  cornerRadius: 22,
                  animate: true,
                  animationDuration: 420,
                  slidingPill: true,
                  animationStyle: ToggleAnimationStyle.morph,
                  decorationStyle: ToggleDecorationStyle.aurora,
                  pillStyle: TogglePillStyle.liquid,
                  pillInset: const EdgeInsets.all(5),
                  pillElevation: 5,
                  iconSize: 15,
                  enableActiveShimmer: true,
                  enableIconWiggle: true,
                  hapticFeedback: true,
                  activeFgColor: Colors.white,
                  inactiveFgColor: const Color(0xFF475569),
                  inactiveBgColor: Colors.white,
                  activeBgColor: const [Color(0xFF06B6D4), Color(0xFF7C3AED)],
                  trackBorderColor: Colors.white70,
                  onToggle: (i) => debugPrint('Mode $i'),
                ),

                10.verticalSpace,
                ImageSlider(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ImageSlider extends StatefulWidget {
  const ImageSlider({super.key});

  @override
  State<ImageSlider> createState() => _ImageSliderState();
}

class _ImageSliderState extends State<ImageSlider> {
  int currentIndex = 0;
  Timer? timer;

  final List<Map<String, String>> items = [
    {
      "image": "assets/images/o1.jpg",
      "name": "Beyond the Dunes",
      "year": "2025",
      "kind": "Adventure",
    },
    {
      "image": "assets/images/o2.jpg",
      "name": "Neon Afterglow",
      "year": "2026",
      "kind": "Adventure",
    },
    {
      "image": "assets/images/onboarding1.jpg",
      "name": "Neon Afterglow",
      "year": "2026",
      "kind": "Adventure",
    },
    {
      "image": "assets/images/o3.jpg",
      "name": "The Last Orbit",
      "year": "2024",
      "kind": "Adventure",
    },
  ];

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (!mounted) return;

      setState(() {
        currentIndex = (currentIndex + 1) % items.length;
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  // Smooth Fade Animation
  Widget fadeAnimation({
    required Widget child,
    Duration duration = const Duration(milliseconds: 1000),
  }) {
    return AnimatedSwitcher(
      duration: duration,
      switchInCurve: Curves.easeInOut,
      switchOutCurve: Curves.easeInOut,
      transitionBuilder: (child, animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final movie = items[currentIndex];

    return Container(
      width: 342.w,
      height: 304.h,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(22.r)),
      child: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 1800),
              switchInCurve: Curves.easeInOut,
              switchOutCurve: Curves.easeInOut,
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(
                    scale: Tween<double>(begin: 1.08, end: 1.0).animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOutCubic,
                      ),
                    ),
                    child: child,
                  ),
                );
              },
              child: ClipRRect(
                key: ValueKey(items[currentIndex]["image"]),
                borderRadius: BorderRadius.circular(22.r),
                child: Image.asset(
                  items[currentIndex]["image"]!,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // Dark Gradient Overlay
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22.r),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.15),
                      Colors.transparent,
                      Colors.black.withOpacity(0.85),
                    ],
                    stops: const [0.0, 0.35, 1.0],
                  ),
                ),
              ),
            ),
          ),

          // Trending Badge
          Positioned(
            left: 16.w,
            top: 16.h,
            child: fadeAnimation(
              child: Container(
                key: ValueKey("badge_$currentIndex"),
                height: 25.h,
                width: 122.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xff0D0F12),
                  borderRadius: BorderRadius.circular(7.r),
                ),
                child: Text(
                  "#${currentIndex + 1} TRENDING TODAY",
                  style: TextStyle(
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          // Movie Name
          Positioned(
            left: 18.w,
            top: 147.h,
            child: fadeAnimation(
              duration: const Duration(milliseconds: 900),
              child: SizedBox(
                key: ValueKey(movie["name"]),
                width: 150.w,
                child: Text(
                  movie["name"]!,
                  style: TextStyle(
                    fontSize: 30.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          // Movie Details
          Positioned(
            left: 18.w,
            top: 239.h,
            child: fadeAnimation(
              child: SizedBox(
                key: ValueKey("${movie["year"]}_${movie["kind"]}"),
                width: 160.w,
                child: Text(
                  "${movie["year"]}   ·   ${movie["kind"]}",
                  style: TextStyle(fontSize: 11.sp, color: Colors.white),
                ),
              ),
            ),
          ),

          // View Film Button
          Positioned(
            left: 18.w,
            top: 266.h,
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(8.r),
              child: Container(
                height: 27.h,
                width: 105.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Theme.of(context).highlightColor,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  "View film",
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          // Add To Watchlist Button
          Positioned(
            left: 290.w,
            top: 253.h,
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(12.r),
              child: Container(
                height: 36.h,
                width: 36.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xff0D0F12),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: const Icon(Icons.add, size: 30, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
