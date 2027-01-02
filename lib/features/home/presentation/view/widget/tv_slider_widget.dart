import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinema_scope/features/details/presentation/view/screens/details.dart';
import 'package:cinema_scope/features/home/domain/entities/tv_show_entity.dart';
import 'package:cinema_scope/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TvSliderWidget extends StatefulWidget {
  const TvSliderWidget({super.key, required this.items});

  final TvShowEntity items;

  @override
  State<TvSliderWidget> createState() => _SliderWidgetState();
}

class _SliderWidgetState extends State<TvSliderWidget> {
  int currentIndex = 0;
  Timer? timer;

  List<ResultsTvShowEntity> get items => widget.items.results;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted || items.length <= 1) return;

      setState(() {
        currentIndex = (currentIndex + 1) % items.length;
      });
    });
  }

  @override
  void didUpdateWidget(covariant TvSliderWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (items.isEmpty || currentIndex >= items.length) {
      currentIndex = 0;
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void _openDetails(int tvId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Details(
          id: tvId,
          isMovie: false,
        ),
      ),
    );
  }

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
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    final show = items[currentIndex];
    final theme = Theme.of(context);
    final l10n = S.of(context);

    return GestureDetector(
      onTap: () => _openDetails(show.id),
      child: Container(
        width: 342.w,
        height: 304.h,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22.r),
        ),
        child: Stack(
          fit: StackFit.expand,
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
                child: CachedNetworkImage(
                  key: ValueKey(show.id),
                  imageUrl:
                      'https://image.tmdb.org/t/p/w780${show.backdropPath}',
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  fadeInDuration: const Duration(milliseconds: 300),
                  placeholder: (context, url) => Skeletonizer(
                    enabled: true,
                    effect: ShimmerEffect(
                      baseColor: theme.hoverColor,
                      highlightColor:
                          theme.highlightColor.withValues(alpha: 0.35),
                      duration: const Duration(milliseconds: 1500),
                    ),
                    child: const Bone.square(size: double.infinity),
                  ),
                  errorWidget: (context, url, error) => ColoredBox(
                    color: theme.hoverColor,
                    child: Icon(
                      Icons.tv_outlined,
                      color: theme.unselectedWidgetColor,
                    ),
                  ),
                ),
              ),
            ),

            // Gradient Overlay
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.15),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.90),
                  ],
                  stops: const [0.0, 0.35, 1.0],
                ),
              ),
            ),

            // Content
            Padding(
              padding: EdgeInsets.all(18.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Trending Badge
                  fadeAnimation(
                    child: Container(
                      key: ValueKey('badge_$currentIndex'),
                      height: 25.h,
                      width: 122.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xff0D0F12),
                        borderRadius: BorderRadius.circular(7.r),
                      ),
                      child: Text(
                        l10n.trendingToday(currentIndex + 1),
                        style: TextStyle(
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),

                  // TV Show Title
                  fadeAnimation(
                    duration: const Duration(milliseconds: 900),
                    child: SizedBox(
                      key: ValueKey('title_${show.id}'),
                      width: 260.w,
                      child: Text(
                        show.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 27.sp,
                          height: 1.15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 9.h),

                  // TV Show Details
                  fadeAnimation(
                    child: Text(
                      '${show.firstAirDate}   ·   ${l10n.tvShow}',
                      key: ValueKey('details_${show.id}'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: Colors.white70,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Bottom Actions
                  Row(
                    children: [
                      InkWell(
                        onTap: () => _openDetails(show.id),
                        borderRadius: BorderRadius.circular(8.r),
                        child: Container(
                          height: 34.h,
                          width: 112.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: theme.highlightColor,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            l10n.viewShow,
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      const Spacer(),

                      InkWell(
                        onTap: () {
                          // Watchlist action can be connected here later.
                        },
                        borderRadius: BorderRadius.circular(12.r),
                        child: Container(
                          height: 36.h,
                          width: 36.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xff0D0F12),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: const Icon(
                            Icons.add,
                            size: 25,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}