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
    required this.id,
    required this.isMovie,
  });

  final String? image;
  final double? rate;
  final String? name;
  final String? date;
  final int? id;
  final bool? isMovie;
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
          (movie) => PosterData(
            image: movie.posterPath,
            rate: movie.voteAverage,
            name: movie.title,
            date: movie.releaseDate,
            id: movie.id,
            isMovie: true,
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
          (show) => PosterData(
            image: show.posterPath,
            rate: show.voteAverage,
            name: show.name,
            date: show.firstAirDate,
            id: show.id,
            isMovie: false,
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
  void initState() {
    super.initState();
    _syncPage();
  }

  @override
  void didUpdateWidget(covariant PostersGrid oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.data != oldWidget.data) {
      _syncPage();
    }
  }

  void _syncPage() {
    final data = widget.data;
    if (data == null) return;

    _page = data.page.clamp(1, 500);
    _total = data.totalPages.clamp(1, 500);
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

  Widget _loading(BuildContext context) {
    final theme = Theme.of(context);

    return Skeletonizer(
      enabled: true,
      effect: ShimmerEffect(
        baseColor: theme.hoverColor,
        highlightColor: theme.highlightColor.withValues(alpha: 0.35),
        duration: const Duration(milliseconds: 1500),
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: _padding,
        gridDelegate: _delegate,
        itemCount: 6,
        itemBuilder: (_, _) => const ItemWidget(
          imageUrl: null,
          rate: 0,
          name: 'Loading title',
          date: '2025',
          id: null,
          isMovie: null,
        ),
      ),
    );
  }

  Widget _errorWidget(BuildContext context, String error) {
    final theme = Theme.of(context);
    final accent = theme.highlightColor;

    return Stack(
      children: [
        IgnorePointer(
          child: Opacity(
            opacity: 0.35,
            child: _loading(context),
          ),
        ),
        Positioned(
          top: 150.h,
          left: 24.w,
          right: 24.w,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 14.w,
              vertical: 16.h,
            ),
            decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: accent.withValues(alpha: 0.5),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black38,
                  blurRadius: 18,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.wifi_off_rounded,
                  color: accent,
                ),
                SizedBox(height: 8.h),
                Text(
                  error,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                ),
                SizedBox(height: 4.h),
                TextButton(
                  onPressed: () => widget.onPageSelected(_page),
                  child: Text(
                    'Retry',
                    style: TextStyle(color: accent),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _postersGrid(PosterPage data) {
    return SliverPadding(
      padding: _padding,
      sliver: SliverGrid.builder(
        gridDelegate: _delegate,
        itemCount: data.posters.length,
        itemBuilder: (context, index) {
          final poster = data.posters[index];

          return ItemWidget(
            imageUrl: poster.image,
            rate: poster.rate,
            name: poster.name,
            date: poster.date,
            id: poster.id,
            isMovie: poster.isMovie,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;

    return CustomScrollView(
      controller: _scroll,
      physics: const BouncingScrollPhysics(),
      slivers: [
        if (widget.error != null)
          SliverToBoxAdapter(
            child: _errorWidget(context, widget.error!),
          )
        else if (data == null)
          SliverToBoxAdapter(
            child: _loading(context),
          )
        else if (data.posters.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: 100.h),
              child: Center(
                child: Text(
                  'No results found',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ),
          )
        else
          _postersGrid(data),

        if (data != null && data.totalPages > 1)
          SliverToBoxAdapter(
            child: Padding(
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
          ),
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
    final theme = Theme.of(context);
    final highlight = theme.highlightColor;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Page $current of $total',
          style: TextStyle(
            fontSize: 11.sp,
            color: theme.hintColor,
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
                SizedBox(
                  width: 24.w,
                  height: 40.h,
                  child: Center(
                    child: Text(
                      '…',
                      style: TextStyle(color: theme.hintColor),
                    ),
                  ),
                )
              else
                Semantics(
                  button: true,
                  selected: page == current,
                  label: 'Page $page',
                  child: GestureDetector(
                    onTap: page == current ? null : () => onTap(page),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 40.w,
                      height: 40.h,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: page == current
                            ? highlight
                            : theme.hoverColor,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: page == current
                              ? highlight
                              : theme.dividerColor,
                        ),
                        boxShadow: page == current
                            ? [
                                BoxShadow(
                                  color: highlight.withValues(alpha: 0.35),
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
                              : theme.hintColor,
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
