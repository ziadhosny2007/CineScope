import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinema_scope/core/di/service_locator.dart';
import 'package:cinema_scope/core/helper/context_extension.dart';
import 'package:cinema_scope/features/details/domain/entities/movie_details_entity.dart';
import 'package:cinema_scope/features/details/domain/entities/tv_details_entity.dart'
    as tv;
import 'package:cinema_scope/features/details/presentation/view/screens/person_details_view.dart';
import 'package:cinema_scope/features/details/presentation/view/screens/tv_season_details.dart';
import 'package:cinema_scope/features/details/presentation/view_model/movie_details/movie_details_cubit.dart';
import 'package:cinema_scope/features/details/presentation/view_model/tv_details/tv_show_details_cubit.dart';
import 'package:cinema_scope/features/home/presentation/view/widget/item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';

class Details extends StatefulWidget {
  const Details({super.key, required this.id, required this.isMovie});

  final int id;
  final bool isMovie;

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  bool toWatch = true;
  bool watched = false;
  bool saved = true;
  bool expanded = false;
  bool bookmarked = false;

  static const String _imageBaseUrl = 'https://image.tmdb.org/t/p/';

  // =========================================================
  // COLORS
  // =========================================================

  ThemeData get _theme => Theme.of(context);
  Color get _bg => _theme.scaffoldBackgroundColor;
  Color get _card => _theme.hoverColor;
  Color get _accent => _theme.highlightColor;
  Color get _onAccent => _theme.secondaryHeaderColor;
  Color get _soft => _theme.canvasColor;
  Color get _muted => _theme.unselectedWidgetColor;
  Color get _text => _theme.textTheme.titleMedium!.color!;

  TextStyle _t(
    double size, {
    Color? color,
    FontWeight weight = FontWeight.w400,
    double? height,
  }) {
    return TextStyle(
      fontSize: size.sp,
      color: color ?? _text,
      fontWeight: weight,
      height: height,
    );
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: ThemeData.estimateBrightnessForColor(_bg) == Brightness.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: widget.isMovie ? _movieProvider() : _tvProvider(),
    );
  }

  // =========================================================
  // OPEN PERSON DETAILS
  // =========================================================

  void _openPersonDetails(int personId) {
    if (personId <= 0) return;

    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => PersonDetailsView(personId: personId)),
    );
  }

  // =========================================================
  // MOVIE PROVIDER
  // =========================================================

  Widget _movieProvider() {
    return BlocProvider(
      create: (_) =>
          serviceLocator<MovieDetailsCubit>()..getMovieDetails(widget.id),
      child: BlocBuilder<MovieDetailsCubit, MovieDetailsState>(
        builder: (context, state) {
          if (state is MovieDetailsSuccess) {
            return _movieContent(state.data);
          }

          if (state is MovieDetailsError) {
            return _error(
              state.error,
              () =>
                  context.read<MovieDetailsCubit>().getMovieDetails(widget.id),
            );
          }

          return _loading('Loading movie details...');
        },
      ),
    );
  }

  // =========================================================
  // TV SHOW PROVIDER
  // =========================================================

  Widget _tvProvider() {
    return BlocProvider(
      create: (_) =>
          serviceLocator<TvShowDetailsCubit>()..getTvShowDetails(widget.id),
      child: BlocBuilder<TvShowDetailsCubit, TvShowDetailsState>(
        builder: (context, state) {
          if (state is TvShowDetailsSuccess) {
            return _tvShowContent(state.data);
          }

          if (state is TvShowDetailsError) {
            return _error(
              state.message,
              () => context.read<TvShowDetailsCubit>().getTvShowDetails(
                widget.id,
              ),
            );
          }

          return _loading('Loading TV show details...');
        },
      ),
    );
  }

  // =========================================================
  // MOVIE CONTENT
  // =========================================================

  Widget _movieContent(MovieDetailsEntity movie) {
    return Scaffold(
      backgroundColor: _bg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          _appBar(movie),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 0),
            sliver: SliverList.list(children: _info(movie)),
          ),
          _title('Cast'),
          SliverToBoxAdapter(child: _cast(movie)),
          SliverToBoxAdapter(child: _crew(movie)),
          _title('Similar movies'),
          SliverToBoxAdapter(child: _similar(movie)),
          SliverToBoxAdapter(child: SizedBox(height: 32.h)),
        ],
      ),
    );
  }

  // =========================================================
  // TV SHOW CONTENT
  // =========================================================

  Widget _tvShowContent(tv.TvShowDetailsEntity show) {
    return Scaffold(
      backgroundColor: _bg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          _tvAppBar(show),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 0),
            sliver: SliverList.list(children: _tvInfo(show)),
          ),
          _title('Seasons'),
          SliverToBoxAdapter(child: _tvSeasons(show)),
          _title('Cast'),
          SliverToBoxAdapter(child: _tvCast(show)),
          SliverToBoxAdapter(child: _tvCrew(show)),
          _title('Similar TV Shows'),
          SliverToBoxAdapter(child: _tvSimilar(show)),
          SliverToBoxAdapter(child: SizedBox(height: 32.h)),
        ],
      ),
    );
  }

  // =========================================================
  // LOADING
  // =========================================================

  Widget _loading([String message = 'Loading details...']) {
    Widget bone(double width, double height, [double radius = 8]) {
      return Bone(
        width: width,
        height: height,
        borderRadius: BorderRadius.circular(radius.r),
      );
    }

    final topInset = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          Skeletonizer.zone(
            effect: ShimmerEffect(baseColor: _card, highlightColor: _soft),
            child: ListView(
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                bone(double.infinity, 270.h + topInset, 0),
                Padding(
                  padding: EdgeInsets.fromLTRB(24.w, 20.h, 24.w, 24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bone(270.w, 24.h, 12),
                      SizedBox(height: 12.h),
                      bone(160.w, 12.h),
                      SizedBox(height: 20.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [bone(70.w, 14.h), bone(120.w, 14.h)],
                      ),
                      SizedBox(height: 20.h),
                      bone(double.infinity, 48.h, 12),
                      SizedBox(height: 24.h),
                      bone(120.w, 18.h),
                      SizedBox(height: 18.h),
                      bone(double.infinity, 11.h),
                      SizedBox(height: 10.h),
                      bone(double.infinity, 11.h),
                      SizedBox(height: 10.h),
                      bone(220.w, 11.h),
                      SizedBox(height: 24.h),
                      Text(message, style: _t(11, color: _muted)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.only(left: 16.w, top: 8.h),
              child: _backButton(),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // ERROR
  // =========================================================

  Widget _error(String message, VoidCallback onRetry) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.error_outline, color: _accent, size: 48.r),
                    SizedBox(height: 16.h),
                    Text(
                      'Something went wrong',
                      style: _t(18, weight: FontWeight.w700),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: _t(13, color: _muted, height: 1.5),
                    ),
                    SizedBox(height: 24.h),
                    FilledButton(
                      onPressed: onRetry,
                      style: FilledButton.styleFrom(
                        backgroundColor: _accent,
                        foregroundColor: _onAccent,
                      ),
                      child: const Text('Try again'),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 16.w, top: 8.h),
              child: _backButton(),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // BACK BUTTON
  // =========================================================

  Widget _backButton() {
    return IconButton(
      onPressed: () => Navigator.maybePop(context),
      icon: Icon(Icons.arrow_back_ios_new, color: _text, size: 18.r),
    );
  }

  // =========================================================
  // MOVIE APP BAR
  // =========================================================

  Widget _appBar(MovieDetailsEntity movie) {
    return SliverAppBar(
      stretch: true,
      pinned: true,
      expandedHeight: 320.h,
      backgroundColor: _bg,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      leadingWidth: 68.w,

      leading: Padding(
        padding: EdgeInsets.only(left: 24.w),
        child: Center(
          child: _iconButton(
            Icons.arrow_back_ios_new,
            () => Navigator.maybePop(context),
          ),
        ),
      ),
      actions: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: _bg,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Text('Library', style: _t(13)),
        ),
        SizedBox(width: 12.w),
        _iconButton(
          bookmarked ? Icons.bookmark : Icons.bookmark_border,
          () => setState(() => bookmarked = !bookmarked),
        ),
        SizedBox(width: 24.w),
      ],
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        title: Text(
          movie.tagline.isNotEmpty ? movie.tagline : 'FEATURED FILM',
          style: _t(11, weight: FontWeight.w700),
        ),
        titlePadding: EdgeInsets.only(left: 24.w, bottom: 16.h),
        background: Stack(
          fit: StackFit.expand,
          children: [
            _networkImage(movie.backdropPath, size: 'w1280'),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    _bg.withValues(alpha: 0),
                    _bg.withValues(alpha: 0),
                    _bg,
                  ],
                  stops: const [0, 0.55, 1],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // MOVIE INFORMATION
  // =========================================================

  List<Widget> _info(MovieDetailsEntity movie) {
    final year = movie.releaseDate.isNotEmpty
        ? movie.releaseDate.split('-').first
        : 'Unknown';

    final hours = movie.runtime ~/ 60;
    final minutes = movie.runtime % 60;

    final duration = movie.runtime > 0
        ? '${hours}h ${minutes}m'
        : 'Unknown duration';

    final genres = movie.genres.map((genre) => genre.name).join('  |  ');

    return [
      Text(movie.title, style: _t(28, weight: FontWeight.w800)),
      SizedBox(height: 10.h),
      Text(
        '$year  •  $duration  •  ${movie.adult ? '18+' : 'PG'}',
        style: _t(13, color: _muted),
      ),
      SizedBox(height: 14.h),
      Row(
        children: [
          Icon(Icons.star_border_rounded, color: _accent, size: 20.r),
          SizedBox(width: 6.w),
          Text(
            movie.voteAverage.toStringAsFixed(1),
            style: _t(16, weight: FontWeight.w700),
          ),
          Text(
            ' / 10  •  ${movie.voteCount} ratings',
            style: _t(12, color: _muted),
          ),
        ],
      ),
      SizedBox(height: 10.h),
      Text(
        genres.isEmpty ? 'No genres available' : genres,
        style: _t(12, color: _accent),
      ),
      SizedBox(height: 20.h),
      FilledButton(
        onPressed: () => _watchTrailer(movie),
        style: FilledButton.styleFrom(
          backgroundColor: _accent,
          foregroundColor: _onAccent,
          minimumSize: Size(double.infinity, 50.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Text(
          'Watch trailer',
          style: _t(14, color: _onAccent, weight: FontWeight.w700),
        ),
      ),
      SizedBox(height: 12.h),
      _watchlistButtons(),
      SizedBox(height: 26.h),
      Text('The story', style: _t(18, weight: FontWeight.w700)),
      SizedBox(height: 10.h),
      Text(
        movie.overview.isNotEmpty ? movie.overview : 'No overview available.',
        maxLines: expanded ? null : 3,
        overflow: expanded ? null : TextOverflow.ellipsis,
        style: _t(13, color: _muted, height: 1.6),
      ),
      SizedBox(height: 14.h),
      GestureDetector(
        onTap: () => setState(() => expanded = !expanded),
        child: Text(
          expanded ? 'Show less' : 'Read more',
          style: _t(13, color: _accent, weight: FontWeight.w600),
        ),
      ),
    ];
  }

  // =========================================================
  // TV SHOW APP BAR
  // =========================================================

  Widget _tvAppBar(tv.TvShowDetailsEntity show) {
    return SliverAppBar(
      stretch: true,
      pinned: true,
      expandedHeight: 300.h,
      backgroundColor: _bg,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      leadingWidth: 68.w,
      leading: Padding(
        padding: EdgeInsets.only(left: 24.w),
        child: Center(
          child: _iconButton(
            Icons.arrow_back_ios_new,
            () => Navigator.maybePop(context),
          ),
        ),
      ),
      actions: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: _bg,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Text('TV SERIES', style: _t(11, weight: FontWeight.w700)),
        ),
        SizedBox(width: 12.w),
        _iconButton(
          bookmarked ? Icons.bookmark : Icons.bookmark_border,
          () => setState(() => bookmarked = !bookmarked),
        ),
        SizedBox(width: 24.w),
      ],
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        background: Stack(
          fit: StackFit.expand,
          children: [
            _networkImage(show.backdropPath, size: 'w1280'),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    _bg.withValues(alpha: 0),
                    _bg.withValues(alpha: 0.2),
                    _bg,
                  ],
                  stops: const [0, 0.55, 1],
                ),
              ),
            ),
            Positioned(
              left: 24.w,
              right: 24.w,
              bottom: 18.h,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    show.tagline.isNotEmpty
                        ? show.tagline
                        : 'YOUR NEXT FAVORITE SERIES',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: _t(11, color: Colors.white, weight: FontWeight.w700),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    show.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: _t(25, color: Colors.white, weight: FontWeight.w800),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // TV SHOW INFORMATION
  // =========================================================

  List<Widget> _tvInfo(tv.TvShowDetailsEntity show) {
    final year = show.firstAirDate.isNotEmpty
        ? show.firstAirDate.split('-').first
        : 'Unknown';

    final runtime = show.episodeRunTime.isNotEmpty
        ? '${show.episodeRunTime.first} min / episode'
        : 'Unknown duration';

    final genres = show.genres.map((genre) => genre.name).join('  |  ');

    return [
      Text(show.name, style: _t(28, weight: FontWeight.w800)),
      SizedBox(height: 10.h),
      Text(
        '$year  •  $runtime  •  ${show.adult ? '18+' : 'TV'}',
        style: _t(12, color: _muted),
      ),
      SizedBox(height: 14.h),
      Row(
        children: [
          Icon(Icons.star_rounded, color: _accent, size: 20.r),
          SizedBox(width: 6.w),
          Text(
            show.voteAverage.toStringAsFixed(1),
            style: _t(16, weight: FontWeight.w700),
          ),
          Text(
            ' / 10  •  ${show.voteCount} ratings',
            style: _t(12, color: _muted),
          ),
        ],
      ),
      SizedBox(height: 14.h),
      Wrap(
        spacing: 8.w,
        runSpacing: 8.h,
        children: [
          _tvTag('${show.numberOfSeasons} Seasons'),
          _tvTag('${show.numberOfEpisodes} Episodes'),
          _tvTag(show.status.isEmpty ? 'Unknown status' : show.status),
        ],
      ),
      SizedBox(height: 16.h),
      Text(
        genres.isEmpty ? 'No genres available' : genres,
        style: _t(12, color: _accent),
      ),
      SizedBox(height: 20.h),
      FilledButton(
        onPressed: () => _watchTvTrailer(show),
        style: FilledButton.styleFrom(
          backgroundColor: _accent,
          foregroundColor: _onAccent,
          minimumSize: Size(double.infinity, 50.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Text(
          'Watch trailer',
          style: _t(14, color: _onAccent, weight: FontWeight.w700),
        ),
      ),
      SizedBox(height: 12.h),
      _watchlistButtons(),
      SizedBox(height: 24.h),
      Text('The story', style: _t(18, weight: FontWeight.w700)),
      SizedBox(height: 10.h),
      Text(
        show.overview.isNotEmpty ? show.overview : 'No overview available.',
        maxLines: expanded ? null : 4,
        overflow: expanded ? null : TextOverflow.ellipsis,
        style: _t(13, color: _muted, height: 1.6),
      ),
      SizedBox(height: 12.h),
      GestureDetector(
        onTap: () => setState(() => expanded = !expanded),
        child: Text(
          expanded ? 'Show less' : 'Read more',
          style: _t(13, color: _accent, weight: FontWeight.w600),
        ),
      ),
      SizedBox(height: 20.h),
      if (show.networks.isNotEmpty) ...[
        Text('Available on', style: _t(15, weight: FontWeight.w700)),
        SizedBox(height: 12.h),
        Wrap(
          spacing: 10.w,
          runSpacing: 10.h,
          children: show.networks.map((network) {
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: _card,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Text(network.name, style: _t(12, weight: FontWeight.w600)),
            );
          }).toList(),
        ),
      ],
    ];
  }

  // =========================================================
  // WATCHLIST BUTTONS
  // =========================================================

  Widget _watchlistButtons() {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: _chip(
            toWatch ? '✓ To watch' : 'To watch',
            toWatch,
            () => setState(() => toWatch = !toWatch),
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          flex: 4,
          child: _chip(
            watched ? '✓ Watched' : 'Watched',
            watched,
            () => setState(() => watched = !watched),
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          flex: 3,
          child: _chip(
            saved ? '♥ Saved' : '♡ Save',
            saved,
            () => setState(() => saved = !saved),
          ),
        ),
      ],
    );
  }

  Widget _tvTag(String value) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        value,
        style: _t(11, color: _muted, weight: FontWeight.w600),
      ),
    );
  }

  // =========================================================
  // TRAILER - MOVIE
  // =========================================================

  Future<void> _watchTrailer(MovieDetailsEntity movie) async {
    final videos = movie.videos.results.where((video) {
      return video.site.trim().toLowerCase() == 'youtube' &&
          video.key.trim().isNotEmpty;
    }).toList();

    debugPrint('========== MOVIE TRAILER ==========');
    debugPrint('Movie: ${movie.title}');
    debugPrint('Total YouTube videos: ${videos.length}');

    for (final video in videos) {
      debugPrint(
        'Name: ${video.name} | Type: ${video.type} | '
        'Official: ${video.official} | Key: ${video.key}',
      );
    }

    final trailer = _selectTrailer(videos);

    if (trailer == null) {
      _showTrailerMessage('Trailer is not available for this movie');
      return;
    }

    debugPrint('Selected movie trailer: ${trailer.name}');
    await _openYoutubeVideo(trailer.key);
  }

  // =========================================================
  // TRAILER - TV SHOW
  // =========================================================

  Future<void> _watchTvTrailer(tv.TvShowDetailsEntity show) async {
    final videos = show.videos.where((video) {
      return video.site.trim().toLowerCase() == 'youtube' &&
          video.key.trim().isNotEmpty;
    }).toList();

    debugPrint('========== TV SHOW TRAILER ==========');
    debugPrint('TV Show: ${show.name}');
    debugPrint('Total videos: ${show.videos.length}');
    debugPrint('Total YouTube videos: ${videos.length}');

    for (final video in show.videos) {
      debugPrint(
        'Name: ${video.name} | Site: ${video.site} | '
        'Type: ${video.type} | Official: ${video.official} | '
        'Key: ${video.key}',
      );
    }

    final trailer = _selectTrailer(videos);

    if (trailer == null) {
      _showTrailerMessage('Trailer is not available for this TV show');
      return;
    }

    debugPrint('Selected TV trailer: ${trailer.name}');
    debugPrint('Selected TV trailer key: ${trailer.key}');

    await _openYoutubeVideo(trailer.key);
  }

  // =========================================================
  // SELECT BEST TRAILER
  // =========================================================

  T? _selectTrailer<T>(List<T> videos) {
    if (videos.isEmpty) return null;

    String getType(T video) =>
        (video as dynamic).type.toString().trim().toLowerCase();

    bool isOfficial(T video) => (video as dynamic).official == true;

    for (final video in videos) {
      if (getType(video) == 'trailer' && isOfficial(video)) {
        return video;
      }
    }

    for (final video in videos) {
      if (getType(video) == 'trailer') {
        return video;
      }
    }

    for (final video in videos) {
      if (getType(video) == 'teaser') {
        return video;
      }
    }

    return videos.first;
  }

  // =========================================================
  // OPEN YOUTUBE VIDEO
  // =========================================================

  Future<void> _openYoutubeVideo(String key) async {
    final cleanKey = key.trim();

    if (cleanKey.isEmpty) {
      _showTrailerMessage('Invalid trailer link');
      return;
    }

    final youtubeUrl = Uri.https('www.youtube.com', '/watch', {'v': cleanKey});

    final fallbackUrl = Uri.https('youtu.be', '/$cleanKey');

    try {
      debugPrint('Opening YouTube URL: $youtubeUrl');

      final opened = await launchUrl(
        youtubeUrl,
        mode: LaunchMode.externalApplication,
      );

      if (opened) {
        debugPrint('YouTube opened successfully');
        return;
      }

      debugPrint('Primary URL failed. Trying fallback URL.');

      final fallbackOpened = await launchUrl(
        fallbackUrl,
        mode: LaunchMode.externalApplication,
      );

      if (fallbackOpened) {
        debugPrint('Fallback URL opened successfully');
      } else {
        _showTrailerMessage('Could not open the trailer');
      }
    } catch (e, stackTrace) {
      debugPrint('YouTube launch error: $e');
      debugPrintStack(stackTrace: stackTrace);
      _showTrailerMessage('Could not open the trailer');
    }
  }

  // =========================================================
  // TRAILER MESSAGE
  // =========================================================

  void _showTrailerMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: TextStyle(color: context.theme.hintColor),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: _card,
        ),
      );
  }

  // =========================================================
  // SECTION TITLE
  // =========================================================

  Widget _title(String text) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(24.w, 26.h, 24.w, 14.h),
      sliver: SliverToBoxAdapter(
        child: Text(text, style: _t(18, weight: FontWeight.w700)),
      ),
    );
  }

  // =========================================================
  // MOVIE CAST
  // =========================================================

  Widget _cast(MovieDetailsEntity movie) {
    final cast = movie.credits.cast;

    if (cast.isEmpty) {
      return _emptySection('No cast information available');
    }

    final items = cast.map((actor) {
      return (
        actor.name,
        actor.character.isNotEmpty ? 'As ${actor.character}' : 'Cast member',
        actor.profilePath,
        actor.id,
      );
    }).toList();

    return _horizontalItems(
      items,
      imageHeight: 112.h,
      cardWidth: 112.w,
      imageSize: 'w185',
    );
  }

  // =========================================================
  // TV CAST
  // =========================================================

  Widget _tvCast(tv.TvShowDetailsEntity show) {
    final cast = show.credits.cast;

    if (cast.isEmpty) {
      return _emptySection('No cast information available');
    }

    final items = cast.map((actor) {
      return (
        actor.name,
        actor.character.isNotEmpty ? 'As ${actor.character}' : 'Cast member',
        actor.profilePath,
        actor.id,
      );
    }).toList();

    return _horizontalItems(
      items,
      imageHeight: 112.h,
      cardWidth: 112.w,
      imageSize: 'w185',
    );
  }

  // =========================================================
  // SIMILAR MOVIES
  // =========================================================

  Widget _similar(MovieDetailsEntity movie) {
    final similar = movie.similar.results;

    if (similar.isEmpty) {
      return _emptySection('No similar movies available');
    }

    return SizedBox(
      height: 210.h,
      child: ScrollConfiguration(
        behavior: const MaterialScrollBehavior().copyWith(overscroll: false),
        child: ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          scrollDirection: Axis.horizontal,
          physics: const ClampingScrollPhysics(),
          itemCount: similar.length,
          separatorBuilder: (_, __) => SizedBox(width: 10.w),
          itemBuilder: (context, index) {
            final item = similar[index];

            return ItemWidget(
              imageUrl: item.posterPath,
              name: item.title,
              rate: item.voteAverage,
              date: item.releaseDate,
              id: item.id,
              isMovie: true,
            );
          },
        ),
      ),
    );
  }

  // =========================================================
  // SIMILAR TV SHOWS
  // =========================================================

  Widget _tvSimilar(tv.TvShowDetailsEntity show) {
    final similar = show.similar;

    if (similar.isEmpty) {
      return _emptySection('No similar TV shows available');
    }

    return SizedBox(
      height: 210.h,
      child: ScrollConfiguration(
        behavior: const MaterialScrollBehavior().copyWith(overscroll: false),
        child: ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          scrollDirection: Axis.horizontal,
          physics: const ClampingScrollPhysics(),
          itemCount: similar.length,
          separatorBuilder: (_, __) => SizedBox(width: 10.w),
          itemBuilder: (context, index) {
            final item = similar[index];

            return ItemWidget(
              imageUrl: item.posterPath,
              name: item.name,
              rate: item.voteAverage,
              date: item.firstAirDate,
              id: item.id,
              isMovie: false,
            );
          },
        ),
      ),
    );
  }

  // =========================================================
  // TV SEASONS
  // =========================================================

  Widget _tvSeasons(tv.TvShowDetailsEntity show) {
    final seasons = show.seasons;

    if (seasons.isEmpty) {
      return _emptySection('No seasons available');
    }

    return SizedBox(
      height: 205.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        scrollDirection: Axis.horizontal,
        physics: const ClampingScrollPhysics(),
        itemCount: seasons.length,
        separatorBuilder: (_, __) => SizedBox(width: 12.w),
        itemBuilder: (context, index) {
          final season = seasons[index];

          return InkWell(
            borderRadius: BorderRadius.circular(12.r),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => TvSeasonDetails(
                    tvId: show.id,
                    seasonNumber: season.seasonNumber,
                  ),
                ),
              );
            },
            child: Container(
              width: 130.w,
              decoration: BoxDecoration(
                color: _card,
                borderRadius: BorderRadius.circular(12.r),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 120.h,
                    width: double.infinity,
                    child: _networkImage(season.posterPath, size: 'w342'),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(9.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            season.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: _t(12, weight: FontWeight.w700),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            '${season.episodeCount} Episodes',
                            style: _t(10, color: _muted),
                          ),
                          const Spacer(),
                          Row(
                            children: [
                              Icon(
                                Icons.star_rounded,
                                color: _accent,
                                size: 13.r,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                season.voteAverage.toStringAsFixed(1),
                                style: _t(10, weight: FontWeight.w600),
                              ),
                              const Spacer(),
                              Icon(
                                Icons.arrow_forward_ios_rounded,
                                color: _muted,
                                size: 11.r,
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
        },
      ),
    );
  }

  // =========================================================
  // MOVIE CREW
  // =========================================================

  Widget _crew(MovieDetailsEntity movie) {
    MovieCrewEntity? director;

    for (final member in movie.credits.crew) {
      if (member.job.toLowerCase() == 'director') {
        director = member;
        break;
      }
    }

    Widget item(String label, String value) {
      return Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: _t(9, color: _muted)),
            SizedBox(height: 5.h),
            Text(value, style: _t(13)),
          ],
        ),
      );
    }

    return Container(
      margin: EdgeInsets.fromLTRB(24.w, 18.h, 24.w, 0),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          item('DIRECTOR', director?.name ?? 'Unknown'),
          item('LANGUAGE', movie.originalLanguage.toUpperCase()),
        ],
      ),
    );
  }

  // =========================================================
  // TV CREW
  // =========================================================

  Widget _tvCrew(tv.TvShowDetailsEntity show) {
    final creators = show.createdBy;
    final companies = show.productionCompanies;

    if (creators.isEmpty && companies.isEmpty) {
      return _emptySection('No production information available');
    }

    return Container(
      margin: EdgeInsets.fromLTRB(24.w, 18.h, 24.w, 0),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (creators.isNotEmpty) ...[
            Text('CREATED BY', style: _t(10, color: _muted)),
            SizedBox(height: 8.h),
            Text(
              creators.map((creator) => creator.name).join(', '),
              style: _t(13, weight: FontWeight.w600),
            ),
          ],
          if (creators.isNotEmpty && companies.isNotEmpty)
            SizedBox(height: 16.h),
          if (companies.isNotEmpty) ...[
            Text('PRODUCTION', style: _t(10, color: _muted)),
            SizedBox(height: 8.h),
            Text(
              companies.map((company) => company.name).join(', '),
              style: _t(13, weight: FontWeight.w600),
            ),
          ],
        ],
      ),
    );
  }

  // =========================================================
  // HORIZONTAL ITEMS
  // =========================================================

  Widget _horizontalItems(
    List<(String, String, String, int)> items, {
    required double imageHeight,
    required double cardWidth,
    String imageSize = 'w500',
  }) {
    return SizedBox(
      height: imageHeight + 60.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const ClampingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        itemCount: items.length,
        separatorBuilder: (_, __) => SizedBox(width: 12.w),
        itemBuilder: (context, index) {
          final (name, subtitle, imagePath, personId) = items[index];

          return InkWell(
            borderRadius: BorderRadius.circular(12.r),
            onTap: () => _openPersonDetails(personId),
            child: SizedBox(
              width: cardWidth,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: SizedBox(
                      height: imageHeight,
                      width: cardWidth,
                      child: _networkImage(imagePath, size: imageSize),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _t(12, weight: FontWeight.w600),
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _t(10, color: _muted),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // =========================================================
  // EMPTY SECTION
  // =========================================================

  Widget _emptySection(String message) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      child: Center(
        child: Text(message, style: _t(12, color: _muted)),
      ),
    );
  }

  // =========================================================
  // CHIP
  // =========================================================

  Widget _chip(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? _soft : _card,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Text(label, style: _t(12, color: active ? _accent : _text)),
      ),
    );
  }

  // =========================================================
  // ICON BUTTON
  // =========================================================

  Widget _iconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44.r,
        width: 44.r,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: _bg,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Icon(icon, color: _text, size: 18.r),
      ),
    );
  }

  // =========================================================
  // NETWORK IMAGE
  // =========================================================

  Widget _networkImage(String path, {String size = 'w500'}) {
    Widget imagePlaceholder() {
      return SizedBox.expand(
        child: Skeletonizer(
          enabled: true,
          effect: ShimmerEffect(baseColor: _card, highlightColor: _soft),
          child: const Bone(width: double.infinity, height: double.infinity),
        ),
      );
    }

    Widget errorPlaceholder() {
      return ColoredBox(
        color: _card,
        child: Center(
          child: Icon(Icons.movie_outlined, color: _muted, size: 30.r),
        ),
      );
    }

    if (path.trim().isEmpty) {
      return errorPlaceholder();
    }

    final imageUrl = '$_imageBaseUrl$size$path';

    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: double.infinity,
      fit: BoxFit.cover,
      placeholder: (context, url) => imagePlaceholder(),
      errorWidget: (context, url, error) => errorPlaceholder(),
      fadeInDuration: const Duration(milliseconds: 300),
      fadeOutDuration: const Duration(milliseconds: 150),
    );
  }
}
