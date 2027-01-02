import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinema_scope/core/helper/context_extension.dart';
import 'package:cinema_scope/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class MovieCard extends StatelessWidget {
  const MovieCard({
    super.key,
    required this.title,
    required this.year,
    required this.genre,
    required this.rating,
    required this.posterUrl,
    this.isSaved = false,
    this.onViewDetails,
    this.onBookmark,
  });

  final String title;
  final String year;
  final String genre;
  final double rating;
  final String posterUrl;
  final bool isSaved;
  final VoidCallback? onViewDetails;
  final VoidCallback? onBookmark;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onViewDetails,
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: context.theme.hoverColor,
          borderRadius: BorderRadius.circular(18.r),
        ),
        child: Row(
          spacing: 16.w,
          children: [
            Skeleton.replace(
              width: 96.w,
              height: 136.h,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: CachedNetworkImage(
                  imageUrl: posterUrl,
                  width: 96.w,
                  height: 136.h,
                  fit: .cover,
                  placeholder: (_, _) => Skeletonizer.zone(
                    child: Bone(width: 96.w, height: 136.h),
                  ),
                  errorWidget: (_, _, _) =>
                      Icon(Icons.movie, color: context.theme.highlightColor),
                ),
              ),
            ),
            Expanded(
              child: SizedBox(
                height: 136.h,
                child: Column(
                  crossAxisAlignment: .start,
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: TextStyle(
                        color: context.theme.hintColor,
                        fontSize: 18.sp,
                        fontWeight: .bold,
                      ),
                    ),
                    Text(
                      "$year · $genre",
                      style: TextStyle(
                        color: context.theme.unselectedWidgetColor,
                        fontSize: 13.sp,
                      ),
                    ),
                    Row(
                      spacing: 6.w,
                      children: [
                        Icon(
                          Icons.star_border_rounded,
                          color: context.theme.highlightColor,
                          size: 20.sp,
                        ),
                        Text(
                          rating.toStringAsFixed(1),
                          style: TextStyle(
                            color: context.theme.hintColor,
                            fontSize: 13.sp,
                            fontWeight: .bold,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          S.of(context).viewDetails,
                          style: TextStyle(
                            color: context.theme.highlightColor,
                            fontSize: 13.sp,
                          ),
                        ),
                        GestureDetector(
                          onTap: onBookmark,
                          child: Icon(
                            isSaved ? Icons.bookmark : Icons.bookmark_border,
                            color: context.theme.highlightColor,
                            size: 24.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}