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
  });

  final String? imageUrl;
  final double? rate;
  final String? name;
  final String? date;
  final bool? isMovie;
  final int? id;

  bool get _isValidItem => id != null && isMovie != null;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final background = theme.scaffoldBackgroundColor;

    return Padding(
      padding: EdgeInsets.only(right: 12.w),
      child: OpenContainer(
        tappable: _isValidItem,
        transitionType: ContainerTransitionType.fadeThrough,
        transitionDuration: const Duration(milliseconds: 400),
        closedElevation: 0,
        openElevation: 0,
        closedColor: background,
        openColor: background,
        closedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
        ),
        closedBuilder: (context, openContainer) {
          return _buildCard(context);
        },
        openBuilder: (context, closeContainer) {
          if (!_isValidItem) {
            return const SizedBox.shrink();
          }

          return Details(id: id!, isMovie: isMovie!);
        },
      ),
    );
  }

  Widget _buildCard(BuildContext context) {
    final theme = context.theme;
    final textColor = theme.hintColor;
    final accent = theme.highlightColor;

    return SizedBox(
      width: 110.w,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 160.h,
            width: 150.w,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: CachedNetworkImage(
                      imageUrl: imageUrl == null || imageUrl!.isEmpty
                          ? ''
                          : 'https://image.tmdb.org/t/p/w342$imageUrl',
                      width: double.infinity,
                      height: double.infinity,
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
                  ),
                ),

                // Rating
                Positioned(
                  left: 8.w,
                  top: 6.h,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 3.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.r),
                      color: const Color(0xff0D0F12).withValues(alpha: 0.9),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.star_border_outlined,
                          size: 14.sp,
                          color: accent,
                        ),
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
          ),

          SizedBox(height: 6.h),

          Text(
            name ?? '',
            maxLines: 1,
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
        ],
      ),
    );
  }
}
