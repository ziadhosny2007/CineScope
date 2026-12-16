import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinema_scope/core/helper/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ItemWidget extends StatefulWidget {
  const ItemWidget({super.key});

  @override
  State<ItemWidget> createState() => _ItemWidgetState();
}

class _ItemWidgetState extends State<ItemWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      width: 109,
      child: Column(
        mainAxisAlignment: .start,
        crossAxisAlignment: .start,
        spacing: 6,
        children: [
          SizedBox(
            height: 150,
            width: 110,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CachedNetworkImage(
                      imageUrl:
                          "https://lumiere-a.akamaihd.net/v1/images/p_disneymovies_hexed_v2_fd40921f.jpeg",
                      width: 110,
                      height: 150.h,
                      fit: BoxFit.cover,
                      fadeInDuration: const Duration(milliseconds: 300),
                      placeholder: (context, url) => const Skeletonizer.zone(
                        child: Bone(width: 110, height: 150),
                      ),
                      errorWidget: (context, url, error) => const ColoredBox(
                        color: Color(0xFF1C1F26),
                        child: Icon(
                          Icons.movie_outlined,
                          color: Colors.white38,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 10,
                  top: 5,
                  child: Container(
                    width: 53,
                    height: 25,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: Color(0xff0D0F12),
                    ),
                    child: Row(
                      mainAxisAlignment: .spaceAround,
                      children: [
                        Icon(
                          Icons.star_border,
                          color: context.theme.highlightColor,
                        ),
                        Text(
                          "8.4",
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: .w600,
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
          Text(
            "Neon Afterglow",
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: .w600,
              color: context.theme.hintColor,
            ),
          ),
          Text(
            "data",
            style: TextStyle(fontSize: 10.sp, color: context.theme.hintColor),
          ),
        ],
      ),
    );
  }
}
