import 'package:animations/animations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinema_scope/core/helper/context_extension.dart';
import 'package:cinema_scope/features/details/presentation/view/screens/details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ItemWidget extends StatelessWidget {
  const ItemWidget({
    super.key,
    required this.imageUrl,
    required this.rate,
    required this.name,
    required this.date,
    required this.id,
    required this.isMovie,
    this.isGrid = false,
    this.subtitle,
  });

  final String? imageUrl;
  final double? rate;
  final String? name;
  final String? date;
  final int? id;

  // Nullable to preserve compatibility with existing usages.
  final bool? isMovie;

  // Grid mode is disabled by default.
  final bool isGrid;

  final String? subtitle;

  bool get _isValidItem => id != null && isMovie != null;

  @override
  Widget build(BuildContext context) {
    final background = context.theme.scaffoldBackgroundColor;

    return Padding(
      padding: EdgeInsets.only(right: isGrid ? 0 : 12.w),
      child: OpenContainer(
        tappable: _isValidItem,
        transitionType: ContainerTransitionType.fadeThrough,
        transitionDuration: const Duration(milliseconds: 400),
        closedElevation: 0,
        openElevation: 0,
        closedColor: background,
        openColor: background,
        closedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        openBuilder: (context, closeContainer) {
          if (!_isValidItem) {
            return const SizedBox.shrink();
          }

          return Details(id: id!, isMovie: isMovie!);
        },
        closedBuilder: (context, openContainer) {
          return _buildCard(context);
        },
      ),
    );
  }

  Widget _buildCard(BuildContext context) {
    final theme = context.theme;
    final textColor = theme.hintColor;
    final accent = theme.highlightColor;

    final poster = isGrid
        ? AspectRatio(aspectRatio: 0.75, child: _buildPoster(theme, accent))
        : SizedBox(
            height: 160.h,
            width: double.infinity,
            child: _buildPoster(theme, accent),
          );

    return SizedBox(
      width: isGrid ? double.infinity : 120.w,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          poster,
          SizedBox(height: 6.h),

          Text(
            name ?? '',
            maxLines: isGrid ? 2 : 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),

          SizedBox(height: 2.h),

          Text(
            date ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 10.sp, color: textColor),
          ),

          if (subtitle != null && subtitle!.isNotEmpty) ...[
            SizedBox(height: 4.h),
            Text(
              subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 9.sp,
                color: accent,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPoster(ThemeData theme, Color accent) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
            imageUrl: imageUrl == null || imageUrl!.isEmpty
                ? ''
                : 'https://image.tmdb.org/t/p/w342$imageUrl',
            fit: BoxFit.cover,
            fadeInDuration: const Duration(milliseconds: 300),
            placeholder: (context, url) {
              return Skeletonizer(
                enabled: true,
                effect: ShimmerEffect(
                  baseColor: theme.hoverColor,
                  highlightColor: accent.withValues(alpha: 0.35),
                  duration: const Duration(milliseconds: 1500),
                ),
                child: const Bone.square(size: double.infinity),
              );
            },
            errorWidget: (context, url, error) {
              return ColoredBox(
                color: theme.hoverColor,
                child: Center(
                  child: Icon(
                    Icons.movie_outlined,
                    color: theme.hintColor,
                    size: 28.r,
                  ),
                ),
              );
            },
          ),

          Positioned(
            left: 8.w,
            top: 6.h,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6.r),
                color: const Color(0xff0D0F12).withValues(alpha: 0.9),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star_border_outlined, size: 14.sp, color: accent),
                  SizedBox(width: 3.w),
                  Text(
                    (rate ?? 0).toStringAsFixed(1),
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
