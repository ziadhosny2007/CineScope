
import 'package:cinema_scope/features/home/domain/entities/movies_entity.dart';
import 'package:cinema_scope/features/home/domain/entities/tv_show_entity.dart';
import 'package:cinema_scope/features/home/presentation/view/widget/item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PosterData {
  const PosterData({
    required this.image,
    required this.rate,
    required this.name,
    required this.date,
  });

  final String? image;
  final double? rate;
  final String? name;
  final String? date;
}

class PosterPage {
  const PosterPage({
    required this.posters,
    required this.page,
    required this.totalPages,
  });

  final List<PosterData> posters;
  final int page;
  final int totalPages;
}

extension MoviesPosterPage on MoviesEntity {
  PosterPage toPosterPage() => PosterPage(
        posters: results
            .map(
              (m) => PosterData(
                image: m.posterPath,
                rate: m.voteAverage,
                name: m.title,
                date: m.releaseDate,
              ),
            )
            .toList(),
        page: page,
        totalPages: totalPages,
      );
}

extension TvPosterPage on TvShowEntity {
  PosterPage toPosterPage() => PosterPage(
        posters: results
            .map(
              (t) => PosterData(
                image: t.posterPath,
                rate: t.voteAverage,
                name: t.name,
                date: t.firstAirDate,
              ),
            )
            .toList(),
        page: page,
        totalPages: totalPages,
      );
}

class PostersGrid extends StatefulWidget {
  const PostersGrid({
    super.key,
    this.data,
    this.error,
    required this.onPageSelected,
  });

  final PosterPage? data;
  final String? error;
  final ValueChanged<int> onPageSelected;

  @override
  State<PostersGrid> createState() => _PostersGridState();
}

class _PostersGridState extends State<PostersGrid> {
  final ScrollController _scroll = ScrollController();

  int _page = 1;
  int _total = 1;

  @override
  void didUpdateWidget(covariant PostersGrid oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.data != null) {
      _page = widget.data!.page.clamp(1, 500);
      _total = widget.data!.totalPages.clamp(1, 500);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _select(int page) {
    if (page == _page) return;

    setState(() {
      _page = page;
    });

    widget.onPageSelected(page);

    if (_scroll.hasClients) {
      _scroll.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  EdgeInsets get _padding =>
      EdgeInsets.fromLTRB(24.w, 10.h, 24.w, 12.h);

  SliverGridDelegate get _delegate =>
      SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 0.62,
      );

  Widget _loading() {
    return Skeletonizer(
      enabled: true,
      effect: const ShimmerEffect(
        baseColor: Color(0xFF1C1F26),
        highlightColor: Color(0xFF7C3AED),
        duration: Duration(milliseconds: 1500),
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: _padding,
        gridDelegate: _delegate,
        itemCount: 6,
        itemBuilder: (_, __) => const ItemWidget(
          imageUrl: null,
          rate: 0,
          name: 'Loading title',
          date: '2025',
        ),
      ),
    );
  }

  Widget _errorWidget(String error) {
    return SizedBox(
      height: 300.h,
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Text(
            error,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _postersGrid(PosterPage data) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: _padding,
      gridDelegate: _delegate,
      itemCount: data.posters.length,
      itemBuilder: (_, index) {
        final poster = data.posters[index];

        return ItemWidget(
          imageUrl: poster.image,
          rate: poster.rate,
          name: poster.name,
          date: poster.date,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;

    return SingleChildScrollView(
      controller: _scroll,
      physics: const BouncingScrollPhysics(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.error != null)
            _errorWidget(widget.error!)
          else if (data == null)
            _loading()
          else
            _postersGrid(data),

          if (data != null && data.totalPages > 1)
            Padding(
              padding: EdgeInsets.only(
                top: 20.h,
                bottom: 30.h,
              ),
              child: PageBar(
                current: _page,
                total: _total,
                onTap: _select,
              ),
            ),
        ],
      ),
    );
  }
}

class PageBar extends StatelessWidget {
  const PageBar({
    super.key,
    required this.current,
    required this.total,
    required this.onTap,
  });

  final int current;
  final int total;
  final ValueChanged<int> onTap;

  List<int?> _pages() {
    final pages = <int>{
      1,
      total,
      for (var i = current - 1; i <= current + 1; i++)
        if (i >= 1 && i <= total) i,
    }.toList()
      ..sort();

    final result = <int?>[];

    for (var i = 0; i < pages.length; i++) {
      if (i > 0 && pages[i] - pages[i - 1] > 1) {
        result.add(null);
      }

      result.add(pages[i]);
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    final highlight = Theme.of(context).highlightColor;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Page $current of $total',
          style: TextStyle(
            fontSize: 11.sp,
            color: Colors.white54,
          ),
        ),

        SizedBox(height: 8.h),

        Wrap(
          alignment: WrapAlignment.center,
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final page in _pages())
              if (page == null)
                const SizedBox(
                  width: 24,
                  height: 40,
                  child: Center(
                    child: Text(
                      '…',
                      style: TextStyle(
                        color: Colors.white38,
                      ),
                    ),
                  ),
                )
              else
                Semantics(
                  button: true,
                  selected: page == current,
                  label: 'Page $page',
                  child: GestureDetector(
                    onTap: page == current
                        ? null
                        : () => onTap(page),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: page == current
                            ? highlight
                            : const Color(0xFF1C1F26),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: page == current
                              ? highlight
                              : Colors.white10,
                        ),
                        boxShadow: page == current
                            ? [
                                BoxShadow(
                                  color: highlight.withValues(alpha: 0.45),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : null,
                      ),
                      child: Text(
                        '$page',
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: page == current
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: page == current
                              ? Colors.white
                              : Colors.white70,
                        ),
                      ),
                    ),
                  ),
                ),
          ],
        ),
      ],
    );
  }
}
