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

  /// null يعني لسه بيحمّل
  final PosterPage? data;
  final String? error;
  final ValueChanged<int> onPageSelected;

  @override
  State<PostersGrid> createState() => _PostersGridState();
}

class _PostersGridState extends State<PostersGrid> {
  final _scroll = ScrollController();
  int _page = 1;
  int _total = 1;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _select(int p) {
    setState(() => _page = p);
    widget.onPageSelected(p);
    if (_scroll.hasClients) {
      _scroll.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  EdgeInsets get _padding => EdgeInsets.fromLTRB(24.w, 10.h, 24.w, 12.h);

  SliverGridDelegate get _delegate => SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    crossAxisSpacing: 14.w,
    mainAxisSpacing: 16.h,
    childAspectRatio: 0.62,
  );

  Widget _loading() => Skeletonizer(
    enabled: true,
    effect: const ShimmerEffect(
      baseColor: Color(0xFF1C1F26),
      highlightColor: Color(0xFF7C3AED),
      duration: Duration(milliseconds: 1500),
    ),
    child: GridView.builder(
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

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    if (data != null) {
      _page = data.page.clamp(1, 500);
      _total = data.totalPages.clamp(1, 500); // TMDB بيقف عند 500
    }

    final Widget body;
    if (widget.error != null) {
      body = Center(child: Text(widget.error!, textAlign: TextAlign.center));
    } else if (data == null) {
      body = _loading();
    } else {
      body = GridView.builder(
        controller: _scroll,
        padding: _padding,
        gridDelegate: _delegate,
        itemCount: data.posters.length,
        itemBuilder: (_, i) {
          final p = data.posters[i];
          return ItemWidget(
            imageUrl: p.image,
            rate: p.rate,
            name: p.name,
            date: p.date,
          );
        },
      );
    }

    return Column(
      children: [
        Expanded(child: body),
        if (_total > 1) PageBar(current: _page, total: _total, onTap: _select),
        SizedBox(height: 8.h),
      ],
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

  // مثال: 1 … 4 [5] 6 … 500 (null يعني …)
  List<int?> _pages() {
    final set = <int>{
      1,
      total,
      for (var i = current - 1; i <= current + 1; i++)
        if (i >= 1 && i <= total) i,
    }.toList()..sort();

    final out = <int?>[];
    for (var i = 0; i < set.length; i++) {
      if (i > 0 && set[i] - set[i - 1] > 1) out.add(null);
      out.add(set[i]);
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final highlight = Theme.of(context).highlightColor;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Page $current of $total',
          style: TextStyle(fontSize: 11.sp, color: Colors.white54),
        ),
        SizedBox(height: 8.h),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final p in _pages())
              if (p == null)
                const SizedBox(
                  width: 24,
                  height: 40,
                  child: Center(
                    child: Text('…', style: TextStyle(color: Colors.white38)),
                  ),
                )
              else
                Semantics(
                  button: true,
                  selected: p == current,
                  label: 'Page $p',
                  child: GestureDetector(
                    onTap: p == current ? null : () => onTap(p),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: p == current
                            ? highlight
                            : const Color(0xFF1C1F26),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: p == current ? highlight : Colors.white10,
                        ),
                        boxShadow: p == current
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
                        '$p',
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: p == current
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: p == current ? Colors.white : Colors.white70,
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
