import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinema_scope/core/di/service_locator.dart';
import 'package:cinema_scope/features/details/domain/entities/tv_season_details_entity.dart';
import 'package:cinema_scope/features/details/presentation/view_model/tv_season_details/tv_season_details_cubit.dart';
import 'package:cinema_scope/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TvSeasonDetails extends StatelessWidget {
  TvSeasonDetails({
    super.key,
    required this.tvId,
    required this.seasonNumber,
  });

  final int tvId;
  final int seasonNumber;

  static const String _imageBaseUrl = 'https://image.tmdb.org/t/p/';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => serviceLocator<TvSeasonDetailsCubit>()
        ..getTvSeasonDetails(
          id: tvId,
          seasonNumber: seasonNumber,
        ),
      child: BlocBuilder<TvSeasonDetailsCubit, TvSeasonDetailsState>(
        builder: (context, state) {
          if (state is TvSeasonDetailsSuccess) {
            return _content(context, state.data);
          }

          if (state is TvSeasonDetailsError) {
            return _error(context, state.message);
          }

          return _loading(context);
        },
      ),
    );
  }

  // --------------------------------------------------
  // Content
  // --------------------------------------------------

  Widget _content(
    BuildContext context,
    TvSeasonDetailsEntity season,
  ) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final textColor =
        theme.textTheme.titleMedium?.color ?? Colors.white;
    final mutedColor = theme.unselectedWidgetColor;
    final accentColor = theme.highlightColor;

    final totalRuntime = season.episodes.fold<int>(
      0,
      (total, episode) => total + episode.runtime,
    );

    final hours = totalRuntime ~/ 60;
    final minutes = totalRuntime % 60;

    final totalDuration = totalRuntime > 0
        ? l10n.movieRuntime(hours, minutes)
        : l10n.unknownDuration;

    final airYear = season.airDate.isNotEmpty
        ? season.airDate.split('-').first
        : l10n.unknown;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _appBar(context, season),

          SliverPadding(
            padding: EdgeInsets.fromLTRB(24.w, 20.h, 24.w, 0),
            sliver: SliverList.list(
              children: [
                Text(
                  season.name,
                  style: TextStyle(
                    fontSize: 27.sp,
                    fontWeight: FontWeight.w800,
                    color: textColor,
                  ),
                ),
                SizedBox(height: 10.h),

                Text(
                  '${l10n.seasonLabel(season.seasonNumber)}  •  $airYear  •  ${l10n.episodesCount(season.episodes.length)}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: mutedColor,
                  ),
                ),
                SizedBox(height: 14.h),

                Row(
                  children: [
                    Icon(
                      Icons.star_rounded,
                      color: accentColor,
                      size: 21.r,
                    ),
                    SizedBox(width: 5.w),
                    Text(
                      season.voteAverage.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                    Text(
                      ' / 10',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: mutedColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),

                Row(
                  children: [
                    _statCard(
                      context,
                      icon: Icons.movie_outlined,
                      title: l10n.episodes,
                      value: '${season.episodes.length}',
                    ),
                    SizedBox(width: 10.w),
                    _statCard(
                      context,
                      icon: Icons.schedule_rounded,
                      title: l10n.totalRuntime,
                      value: totalDuration,
                    ),
                  ],
                ),
                SizedBox(height: 24.h),

                Text(
                  l10n.aboutThisSeason,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
                SizedBox(height: 10.h),

                Text(
                  season.overview.isNotEmpty
                      ? season.overview
                      : l10n.noOverview,
                  style: TextStyle(
                    fontSize: 13.sp,
                    height: 1.6,
                    color: mutedColor,
                  ),
                ),
                SizedBox(height: 26.h),

                Text(
                  l10n.episodes,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                    color: textColor,
                  ),
                ),
                SizedBox(height: 5.h),

                Text(
                  l10n.episodesInSeason(season.episodes.length),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: mutedColor,
                  ),
                ),
                SizedBox(height: 18.h),
              ],
            ),
          ),

          if (season.episodes.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(24.r),
                child: Center(
                  child: Text(
                    l10n.noEpisodes,
                    style: TextStyle(
                      color: mutedColor,
                      fontSize: 13.sp,
                    ),
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              sliver: SliverList.separated(
                itemCount: season.episodes.length,
                separatorBuilder: (_, __) => SizedBox(height: 16.h),
                itemBuilder: (context, index) {
                  return _episodeCard(
                    context,
                    season.episodes[index],
                  );
                },
              ),
            ),

          SliverToBoxAdapter(
            child: SizedBox(height: 32.h),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // App Bar
  // --------------------------------------------------

  Widget _appBar(
    BuildContext context,
    TvSeasonDetailsEntity season,
  ) {
    final theme = Theme.of(context);
    final bg = theme.scaffoldBackgroundColor;
    final textColor =
        theme.textTheme.titleMedium?.color ?? Colors.white;

    return SliverAppBar(
      pinned: true,
      stretch: true,
      expandedHeight: 280.h,
      backgroundColor: bg,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      leadingWidth: 68.w,
      leading: Padding(
        padding: EdgeInsetsDirectional.only(start: 24.w),
        child: Center(
          child: _iconButton(
            context,
            Icons.arrow_back_ios_new,
            () => Navigator.maybePop(context),
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [
          StretchMode.zoomBackground,
        ],
        background: Stack(
          fit: StackFit.expand,
          children: [
            _networkImage(
              context,
              season.posterPath,
              size: 'w1280',
            ),

            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    bg.withValues(alpha: 0.05),
                    bg.withValues(alpha: 0.15),
                    bg,
                  ],
                  stops: const [0, 0.5, 1],
                ),
              ),
            ),

            if (season.networks.isNotEmpty)
              PositionedDirectional(
                start: 24.w,
                bottom: 18.h,
                child: Text(
                  season.networks
                      .map((network) => network.name)
                      .where((name) => name.isNotEmpty)
                      .join(' • '),
                  style: TextStyle(
                    color: textColor,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // Episode Card
  // --------------------------------------------------

  Widget _episodeCard(
    BuildContext context,
    SeasonEpisodeEntity episode,
  ) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final textColor =
        theme.textTheme.titleMedium?.color ?? Colors.white;
    final mutedColor = theme.unselectedWidgetColor;
    final cardColor = theme.hoverColor;
    final accentColor = theme.highlightColor;

    final date = episode.airDate.isNotEmpty
        ? episode.airDate
        : l10n.releaseDateUnknown;

    final runtime = episode.runtime > 0
        ? l10n.runtimeMinutes(episode.runtime)
        : l10n.unknownDuration;

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14.r),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Stack(
              fit: StackFit.expand,
              children: [
                _networkImage(
                  context,
                  episode.stillPath,
                  size: 'w780',
                ),

                PositionedDirectional(
                  start: 12.w,
                  top: 12.h,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      l10n.episodeShort(episode.episodeNumber),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),

                PositionedDirectional(
                  end: 12.w,
                  top: 12.h,
                  child: Row(
                    children: [
                      Icon(
                        Icons.star_rounded,
                        color: Colors.amber,
                        size: 16.r,
                      ),
                      SizedBox(width: 3.w),
                      Text(
                        episode.voteAverage.toStringAsFixed(1),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.all(14.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  episode.name.isNotEmpty
                      ? episode.name
                      : l10n.episodeLabel(episode.episodeNumber),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 8.h),

                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 13.r,
                      color: mutedColor,
                    ),
                    SizedBox(width: 5.w),
                    Text(
                      date,
                      style: TextStyle(
                        color: mutedColor,
                        fontSize: 11.sp,
                      ),
                    ),
                    SizedBox(width: 14.w),
                    Icon(
                      Icons.schedule_rounded,
                      size: 14.r,
                      color: mutedColor,
                    ),
                    SizedBox(width: 5.w),
                    Text(
                      runtime,
                      style: TextStyle(
                        color: mutedColor,
                        fontSize: 11.sp,
                      ),
                    ),
                  ],
                ),

                if (episode.overview.isNotEmpty) ...[
                  SizedBox(height: 12.h),
                  Text(
                    episode.overview,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: mutedColor,
                      fontSize: 12.sp,
                      height: 1.5,
                    ),
                  ),
                ],

                if (episode.guestStars.isNotEmpty) ...[
                  SizedBox(height: 12.h),
                  Text(
                    l10n.guestStars,
                    style: TextStyle(
                      color: accentColor,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    episode.guestStars
                        .map((guest) => guest.name)
                        .where((name) => name.isNotEmpty)
                        .join(', '),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: mutedColor,
                      fontSize: 11.sp,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // Stat Card
  // --------------------------------------------------

  Widget _statCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
  }) {
    final theme = Theme.of(context);

    return Expanded(
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: theme.hoverColor,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: theme.highlightColor,
              size: 20.r,
            ),
            SizedBox(height: 10.h),
            Text(
              title,
              style: TextStyle(
                color: theme.unselectedWidgetColor,
                fontSize: 10.sp,
              ),
            ),
            SizedBox(height: 5.h),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: theme.textTheme.titleMedium?.color,
                fontSize: 13.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // Loading
  // --------------------------------------------------

  Widget _loading(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          Skeletonizer(
            enabled: true,
            effect: ShimmerEffect(
              baseColor: theme.hoverColor,
              highlightColor: theme.canvasColor,
            ),
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Bone(
                  width: double.infinity,
                  height: 280.h,
                ),
                Padding(
                  padding: EdgeInsets.all(24.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Bone(width: 220.w, height: 25.h),
                      SizedBox(height: 14.h),
                      Bone(width: 150.w, height: 12.h),
                      SizedBox(height: 24.h),
                      Bone(width: double.infinity, height: 60.h),
                      SizedBox(height: 24.h),
                      Bone(width: double.infinity, height: 130.h),
                      SizedBox(height: 16.h),
                      Bone(width: double.infinity, height: 130.h),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                start: 16.w,
                top: 8.h,
              ),
              child: _iconButton(
                context,
                Icons.arrow_back_ios_new,
                () => Navigator.maybePop(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // Error
  // --------------------------------------------------

  Widget _error(
    BuildContext context,
    String message,
  ) {
    final l10n = S.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: theme.highlightColor,
                      size: 48.r,
                    ),
                    SizedBox(height: 16.h),

                    Text(
                      l10n.somethingWentWrong,
                      style: TextStyle(
                        color: theme.textTheme.titleMedium?.color,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 8.h),

                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: theme.unselectedWidgetColor,
                        fontSize: 13.sp,
                      ),
                    ),
                    SizedBox(height: 24.h),

                    FilledButton(
                      onPressed: () {
                        context
                            .read<TvSeasonDetailsCubit>()
                            .getTvSeasonDetails(
                              id: tvId,
                              seasonNumber: seasonNumber,
                            );
                      },
                      child: Text(l10n.tryAgain),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: EdgeInsetsDirectional.only(
                start: 16.w,
                top: 8.h,
              ),
              child: _iconButton(
                context,
                Icons.arrow_back_ios_new,
                () => Navigator.maybePop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // Icon Button
  // --------------------------------------------------

  Widget _iconButton(
    BuildContext context,
    IconData icon,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44.r,
        width: 44.r,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Icon(
          icon,
          color: theme.textTheme.titleMedium?.color,
          size: 18.r,
        ),
      ),
    );
  }

  // --------------------------------------------------
  // Cached Network Image + Skeletonizer
  // --------------------------------------------------

  Widget _networkImage(
    BuildContext context,
    String path, {
    String size = 'w500',
  }) {
    final theme = Theme.of(context);

    final placeholderColor = theme.hoverColor;

    Widget imagePlaceholder() {
      return Skeletonizer(
        enabled: true,
        effect: ShimmerEffect(
          baseColor: placeholderColor,
          highlightColor: theme.canvasColor,
        ),
        child: Bone(
          width: double.infinity,
          height: double.infinity,
        ),
      );
    }

    Widget errorPlaceholder() {
      return ColoredBox(
        color: placeholderColor,
        child: Center(
          child: Icon(
            Icons.movie_outlined,
            color: theme.unselectedWidgetColor,
            size: 30.r,
          ),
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
      placeholder: (context, url) {
        return imagePlaceholder();
      },
      errorWidget: (context, url, error) {
        return errorPlaceholder();
      },
      fadeInDuration: const Duration(milliseconds: 300),
      fadeOutDuration: const Duration(milliseconds: 150),
    );
  }
}