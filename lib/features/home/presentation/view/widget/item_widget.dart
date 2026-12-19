import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinema_scope/core/helper/context_extension.dart';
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
  });

  final String? imageUrl;
  final double? rate;
  final String? name;
  final String? date;

  @override
  Widget build(BuildContext context) {
    final textColor = context.theme.hintColor;

    return Padding(
      padding: EdgeInsets.only(right: 12.w),
      child: SizedBox(
        width: 110.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 160,
              width: 150,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: CachedNetworkImage(
                        imageUrl:
                            "https://image.tmdb.org/t/p/w780${imageUrl ?? ""}",
                        fit: BoxFit.cover,
                        fadeInDuration: const Duration(milliseconds: 300),
                        placeholder: (context, url) => const Skeletonizer(
                          enabled: true,
                          effect: ShimmerEffect(
                            baseColor: Color(0xFF1C1F26),
                            highlightColor: Color(0xFF7C3AED),
                            duration: Duration(milliseconds: 1500),
                          ),
                          child: Bone.square(size: double.infinity),
                        ),
                        errorWidget: (context, url, error) => const ColoredBox(
                          color: Color(0xFF1C1F26),
                          child: Center(
                            child: Icon(
                              Icons.movie_outlined,
                              color: Colors.white38,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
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
                        color: const Color(0xff0D0F12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.star_border_outlined,
                            size: 14.sp,
                            color: context.theme.highlightColor,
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
            SizedBox(height: 6),
            Text(
              name ?? "",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
            SizedBox(height: 2),
            Text(
              date ?? "",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 10.sp, color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}
