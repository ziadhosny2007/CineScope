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
import 'package:cinema_scope/features/details/presentation/view_model/watchList/watchlist.dart';
import 'package:cinema_scope/features/home/presentation/view/widget/item_widget.dart';
import 'package:cinema_scope/features/profile/presentation/cubit/settings_cubit.dart';
import 'package:cinema_scope/features/watchList/domain/entities/media_item.dart';
import 'package:cinema_scope/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';

// أضف Import ملف SettingsCubit هنا.

class Details extends StatefulWidget {
  const Details({super.key, required this.id, required this.isMovie});

  final int id;
  final bool isMovie;

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  bool expanded = false;

  static const String _imageBaseUrl = 'https://image.tmdb.org/t/p/';

  S get _l10n => S.of(context);

  // LANGUAGE
  String _getApiLanguage(String languageCode) {
    return languageCode == 'ar' ? 'ar-SA' : 'en-US';
  }

  String get _currentApiLanguage {
    final languageCode = context
        .read<SettingsCubit>()
        .state
        .locale
        .languageCode;

    return _getApiLanguage(languageCode);
  }

  // COLORS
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

  // BUILD
  @override
  Widget build(BuildContext context) {
    final mediaType = widget.isMovie ? 'movie' : 'tv';

    return BlocProvider(
      create: (_) =>
          serviceLocator<MediaStatusCubit>()..load('${mediaType}_${widget.id}'),
      child: BlocListener<MediaStatusCubit, MediaStatusState>(
        listenWhen: (_, current) => current.error != null,
        listener: (_, state) => _showMessage(state.error!),
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: ThemeData.estimateBrightnessForColor(_bg) == Brightness.dark
              ? SystemUiOverlayStyle.light
              : SystemUiOverlayStyle.dark,
          child: widget.isMovie ? _movieProvider() : _tvProvider(),
        ),
      ),
    );
  }

  // WATCHLIST ITEMS
  MediaItem _movieItem(MovieDetailsEntity movie) => MediaItem(
    id: movie.id,
    mediaType: 'movie',
    title: movie.title,
    posterPath: movie.posterPath,
    year: movie.releaseDate.split('-').first,
    genre: movie.genres.isEmpty ? '' : movie.genres.first.name,
    rating: movie.voteAverage.toDouble(),
  );

  MediaItem _tvItem(tv.TvShowDetailsEntity show) => MediaItem(
    id: show.id,
    mediaType: 'tv',
    title: show.name,
    posterPath: show.posterPath,
    year: show.firstAirDate.split('-').first,
    genre: show.genres.isEmpty ? '' : show.genres.first.name,
    rating: show.voteAverage.toDouble(),
  );

  // PERSON DETAILS
  void _openPersonDetails(int personId) {
    if (personId <= 0) return;

    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => PersonDetailsView(personId: personId)),
    );
  }

  // PROVIDERS
  Widget _movieProvider() {
    return BlocProvider(
      create: (context) {
        final language = _getApiLanguage(
          context.read<SettingsCubit>().state.locale.languageCode,
        );

        return serviceLocator<MovieDetailsCubit>()
          ..getMovieDetails(widget.id, language: language);
      },
      child: BlocListener<SettingsCubit, SettingsState>(
        listenWhen: (previous, current) =>
            previous.locale.languageCode != current.locale.languageCode,
        listener: (context, state) {
          final language = _getApiLanguage(state.locale.languageCode);

          context.read<MovieDetailsCubit>().getMovieDetails(
            widget.id,
            language: language,
          );
        },
        child: BlocBuilder<MovieDetailsCubit, MovieDetailsState>(
          builder: (context, state) {
            if (state is MovieDetailsSuccess) {
              return _movieContent(state.data);
            }

            if (state is MovieDetailsError) {
              return _error(state.error, () {
                context.read<MovieDetailsCubit>().getMovieDetails(
                  widget.id,
                  language: _currentApiLanguage,
                );
              });
            }

            return _loading(_l10n.loadingMovieDetails);
          },
        ),
      ),
    );
  }

  Widget _tvProvider() {
    return BlocProvider(
      create: (context) {
        final language = _getApiLanguage(
          context.read<SettingsCubit>().state.locale.languageCode,
        );

        return serviceLocator<TvShowDetailsCubit>()
          ..getTvShowDetails(widget.id, language: language);
      },
      child: BlocListener<SettingsCubit, SettingsState>(
        listenWhen: (previous, current) =>
            previous.locale.languageCode != current.locale.languageCode,
        listener: (context, state) {
          final language = _getApiLanguage(state.locale.languageCode);

          context.read<TvShowDetailsCubit>().getTvShowDetails(
            widget.id,
            language: language,
          );
        },
        child: BlocBuilder<TvShowDetailsCubit, TvShowDetailsState>(
          builder: (context, state) {
            if (state is TvShowDetailsSuccess) {
              return _tvShowContent(state.data);
            }

            if (state is TvShowDetailsError) {
              return _error(state.message, () {
                context.read<TvShowDetailsCubit>().getTvShowDetails(
                  widget.id,
                  language: _currentApiLanguage,
                );
              });
            }

            return _loading(_l10n.loadingTvDetails);
          },
        ),
      ),
    );
  }

  // CONTENT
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
          _title(_l10n.cast),
          SliverToBoxAdapter(child: _cast(movie)),
          SliverToBoxAdapter(child: _crew(movie)),
          _title(_l10n.similarMovies),
          SliverToBoxAdapter(child: _similar(movie)),
          SliverToBoxAdapter(child: SizedBox(height: 32.h)),
        ],
      ),
    );
  }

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
          _title(_l10n.seasons),
          SliverToBoxAdapter(child: _tvSeasons(show)),
          _title(_l10n.cast),
          SliverToBoxAdapter(child: _tvCast(show)),
          SliverToBoxAdapter(child: _tvCrew(show)),
          _title(_l10n.similarTvShows),
          SliverToBoxAdapter(child: _tvSimilar(show)),
          SliverToBoxAdapter(child: SizedBox(height: 32.h)),
        ],
      ),
    );
  }

  // LOADING
  Widget _loading([String? message]) {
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
                      Text(
                        message ?? _l10n.loadingDetails,
                        style: _t(11, color: _muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsetsDirectional.only(start: 16.w, top: 8.h),
              child: _backButton(),
            ),
          ),
        ],
      ),
    );
  }

  // ERROR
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
                      _l10n.somethingWentWrong,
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
                      child: Text(_l10n.tryAgain),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.only(start: 16.w, top: 8.h),
              child: _backButton(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _backButton() {
    return IconButton(
      onPressed: () => Navigator.maybePop(context),
      icon: Icon(Icons.arrow_back_ios_new, color: _text, size: 18.r),
    );
  }

  // MOVIE APP BAR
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
        padding: EdgeInsetsDirectional.only(start: 24.w),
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
          child: Text(_l10n.library, style: _t(13)),
        ),
        SizedBox(width: 12.w),
        _bookmarkButton(_movieItem(movie)),
        SizedBox(width: 24.w),
      ],
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        title: Text(
          movie.tagline.isNotEmpty ? movie.tagline : _l10n.featuredFilm,
          style: _t(11, weight: FontWeight.w700),
        ),
        titlePadding: EdgeInsetsDirectional.only(start: 24.w, bottom: 16.h),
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

  // MOVIE INFORMATION
  List<Widget> _info(MovieDetailsEntity movie) {
    final year = movie.releaseDate.isNotEmpty
        ? movie.releaseDate.split('-').first
        : _l10n.unknown;

    final hours = movie.runtime ~/ 60;
    final minutes = movie.runtime % 60;

    final duration = movie.runtime > 0
        ? _l10n.movieRuntime(hours, minutes)
        : _l10n.unknownDuration;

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
            ' / 10  •  ${_l10n.ratingCount(movie.voteCount)}',
            style: _t(12, color: _muted),
          ),
        ],
      ),
      SizedBox(height: 10.h),
      Text(
        genres.isEmpty ? _l10n.noGenres : genres,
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
          _l10n.watchTrailer,
          style: _t(14, color: _onAccent, weight: FontWeight.w700),
        ),
      ),
      SizedBox(height: 12.h),
      _watchlistButtons(_movieItem(movie)),
      SizedBox(height: 26.h),
      Text(_l10n.theStory, style: _t(18, weight: FontWeight.w700)),
      SizedBox(height: 10.h),
      Text(
        movie.overview.isNotEmpty ? movie.overview : _l10n.noOverview,
        maxLines: expanded ? null : 3,
        overflow: expanded ? null : TextOverflow.ellipsis,
        style: _t(13, color: _muted, height: 1.6),
      ),
      SizedBox(height: 14.h),
      GestureDetector(
        onTap: () => setState(() => expanded = !expanded),
        child: Text(
          expanded ? _l10n.showLess : _l10n.readMore,
          style: _t(13, color: _accent, weight: FontWeight.w600),
        ),
      ),
    ];
  }

  // TV APP BAR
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
        padding: EdgeInsetsDirectional.only(start: 24.w),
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
          child: Text(_l10n.tvSeries, style: _t(11, weight: FontWeight.w700)),
        ),
        SizedBox(width: 12.w),
        _bookmarkButton(_tvItem(show)),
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
                        : _l10n.nextFavoriteSeries,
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

  // TV INFORMATION
  List<Widget> _tvInfo(tv.TvShowDetailsEntity show) {
    final year = show.firstAirDate.isNotEmpty
        ? show.firstAirDate.split('-').first
        : _l10n.unknown;

    final runtime = show.episodeRunTime.isNotEmpty
        ? _l10n.episodeRuntime(show.episodeRunTime.first)
        : _l10n.unknownDuration;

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
            ' / 10  •  ${_l10n.ratingCount(show.voteCount)}',
            style: _t(12, color: _muted),
          ),
        ],
      ),
      SizedBox(height: 14.h),
      Wrap(
        spacing: 8.w,
        runSpacing: 8.h,
        children: [
          _tvTag(_l10n.seasonsCount(show.numberOfSeasons)),
          _tvTag(_l10n.episodesCount(show.numberOfEpisodes)),
          _tvTag(show.status.isEmpty ? _l10n.unknownStatus : show.status),
        ],
      ),
      SizedBox(height: 16.h),
      Text(
        genres.isEmpty ? _l10n.noGenres : genres,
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
          _l10n.watchTrailer,
          style: _t(14, color: _onAccent, weight: FontWeight.w700),
        ),
      ),
      SizedBox(height: 12.h),
      _watchlistButtons(_tvItem(show)),
      SizedBox(height: 24.h),
      Text(_l10n.theStory, style: _t(18, weight: FontWeight.w700)),
      SizedBox(height: 10.h),
      Text(
        show.overview.isNotEmpty ? show.overview : _l10n.noOverview,
        maxLines: expanded ? null : 4,
        overflow: expanded ? null : TextOverflow.ellipsis,
        style: _t(13, color: _muted, height: 1.6),
      ),
      SizedBox(height: 12.h),
      GestureDetector(
        onTap: () => setState(() => expanded = !expanded),
        child: Text(
          expanded ? _l10n.showLess : _l10n.readMore,
          style: _t(13, color: _accent, weight: FontWeight.w600),
        ),
      ),
      SizedBox(height: 20.h),
      if (show.networks.isNotEmpty) ...[
        Text(_l10n.availableOn, style: _t(15, weight: FontWeight.w700)),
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

  // WATCHLIST BUTTONS
  Widget _bookmarkButton(MediaItem item) {
    return BlocBuilder<MediaStatusCubit, MediaStatusState>(
      builder: (context, state) => _iconButton(
        state.lists.contains(ListType.toWatch)
            ? Icons.bookmark
            : Icons.bookmark_border,
        () => context.read<MediaStatusCubit>().toggle(ListType.toWatch, item),
      ),
    );
  }

  Widget _watchlistButtons(MediaItem item) {
    return BlocBuilder<MediaStatusCubit, MediaStatusState>(
      builder: (context, state) {
        Widget button(ListType type, String off, String on) {
          final active = state.lists.contains(type);

          return _chip(
            active ? on : off,
            active,
            () => context.read<MediaStatusCubit>().toggle(type, item),
          );
        }

        return Opacity(
          opacity: state.isLoading ? 0.5 : 1,
          child: Row(
            spacing: 10.w,
            children: [
              Expanded(
                flex: 4,
                child: button(
                  ListType.toWatch,
                  _l10n.toWatch,
                  '✓ ${_l10n.toWatch}',
                ),
              ),
              Expanded(
                flex: 4,
                child: button(
                  ListType.watched,
                  _l10n.watched,
                  '✓ ${_l10n.watched}',
                ),
              ),
              Expanded(
                flex: 3,
                child: button(
                  ListType.favorites,
                  '♡ ${_l10n.save}',
                  '♥ ${_l10n.savedItem}',
                ),
              ),
            ],
          ),
        );
      },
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

  // TRAILERS
  Future<void> _watchTrailer(MovieDetailsEntity movie) async {
    final videos = movie.videos.results.where((video) {
      return video.site.trim().toLowerCase() == 'youtube' &&
          video.key.trim().isNotEmpty;
    }).toList();

    final trailer = _selectTrailer(videos);

    if (trailer == null) {
      _showMessage(_l10n.noTrailerForMovie);
      return;
    }

    await _openYoutubeVideo(trailer.key);
  }

  Future<void> _watchTvTrailer(tv.TvShowDetailsEntity show) async {
    final videos = show.videos.where((video) {
      return video.site.trim().toLowerCase() == 'youtube' &&
          video.key.trim().isNotEmpty;
    }).toList();

    final trailer = _selectTrailer(videos);

    if (trailer == null) {
      _showMessage(_l10n.noTrailerForTvShow);
      return;
    }

    await _openYoutubeVideo(trailer.key);
  }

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
      if (getType(video) == 'trailer') return video;
    }

    for (final video in videos) {
      if (getType(video) == 'teaser') return video;
    }

    return videos.first;
  }

  Future<void> _openYoutubeVideo(String key) async {
    final l10n = S.of(context);
    final cleanKey = key.trim();

    if (cleanKey.isEmpty) {
      _showMessage(l10n.invalidTrailerLink);
      return;
    }

    final youtubeUrl = Uri.https('www.youtube.com', '/watch', {'v': cleanKey});

    final fallbackUrl = Uri.https('youtu.be', '/$cleanKey');

    try {
      final opened = await launchUrl(
        youtubeUrl,
        mode: LaunchMode.externalApplication,
      );

      if (opened) return;

      final fallbackOpened = await launchUrl(
        fallbackUrl,
        mode: LaunchMode.externalApplication,
      );

      if (!fallbackOpened) {
        _showMessage(l10n.couldNotOpenTrailer);
      }
    } catch (e, stackTrace) {
      debugPrint('YouTube launch error: $e');
      debugPrintStack(stackTrace: stackTrace);
      _showMessage(l10n.couldNotOpenTrailer);
    }
  }

  // SNACKBAR
  void _showMessage(String message) {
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

  // SECTION TITLE
  Widget _title(String text) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(24.w, 26.h, 24.w, 14.h),
      sliver: SliverToBoxAdapter(
        child: Text(text, style: _t(18, weight: FontWeight.w700)),
      ),
    );
  }

  // CAST
  Widget _cast(MovieDetailsEntity movie) {
    final cast = movie.credits.cast;

    if (cast.isEmpty) {
      return _emptySection(_l10n.noCastInfo);
    }

    final items = cast.map((actor) {
      return (
        actor.name,
        actor.character.isNotEmpty
            ? _l10n.asCharacter(actor.character)
            : _l10n.castMember,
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

  Widget _tvCast(tv.TvShowDetailsEntity show) {
    final cast = show.credits.cast;

    if (cast.isEmpty) {
      return _emptySection(_l10n.noCastInfo);
    }

    final items = cast.map((actor) {
      return (
        actor.name,
        actor.character.isNotEmpty
            ? _l10n.asCharacter(actor.character)
            : _l10n.castMember,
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

  // SIMILAR
  Widget _similar(MovieDetailsEntity movie) {
    final similar = movie.similar.results;

    if (similar.isEmpty) {
      return _emptySection(_l10n.noSimilarMovies);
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

  Widget _tvSimilar(tv.TvShowDetailsEntity show) {
    final similar = show.similar;

    if (similar.isEmpty) {
      return _emptySection(_l10n.noSimilarTvShows);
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

  // SEASONS
  Widget _tvSeasons(tv.TvShowDetailsEntity show) {
    final seasons = show.seasons;

    if (seasons.isEmpty) {
      return _emptySection(_l10n.noSeasons);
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
                            _l10n.episodesCount(season.episodeCount),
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

  // CREW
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
          item(_l10n.director, director?.name ?? _l10n.unknown),
          item(_l10n.language, movie.originalLanguage.toUpperCase()),
        ],
      ),
    );
  }

  Widget _tvCrew(tv.TvShowDetailsEntity show) {
    final creators = show.createdBy;
    final companies = show.productionCompanies;

    if (creators.isEmpty && companies.isEmpty) {
      return _emptySection(_l10n.noProductionInfo);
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
            Text(_l10n.createdBy, style: _t(10, color: _muted)),
            SizedBox(height: 8.h),
            Text(
              creators.map((creator) => creator.name).join(', '),
              style: _t(13, weight: FontWeight.w600),
            ),
          ],
          if (creators.isNotEmpty && companies.isNotEmpty)
            SizedBox(height: 16.h),
          if (companies.isNotEmpty) ...[
            Text(_l10n.production, style: _t(10, color: _muted)),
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

  // HORIZONTAL ITEMS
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

  Widget _emptySection(String message) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      child: Center(
        child: Text(message, style: _t(12, color: _muted)),
      ),
    );
  }

  // CHIP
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

  // ICON BUTTON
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

  // NETWORK IMAGE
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

    return CachedNetworkImage(
      imageUrl: '$_imageBaseUrl$size$path',
      width: double.infinity,
      fit: BoxFit.cover,
      placeholder: (context, url) => imagePlaceholder(),
      errorWidget: (context, url, error) => errorPlaceholder(),
      fadeInDuration: const Duration(milliseconds: 300),
      fadeOutDuration: const Duration(milliseconds: 150),
    );
  }
}
