import 'dart:async';

import 'package:cinema_scope/core/helper/context_extension.dart';
import 'package:cinema_scope/core/di/service_locator.dart';
import 'package:cinema_scope/core/routes/app_router.dart';
import 'package:cinema_scope/features/details/presentation/view_model/movie_details/movie_details_cubit.dart';
import 'package:cinema_scope/features/home/presentation/view/screens/see_all.dart';
import 'package:cinema_scope/features/home/presentation/view/widget/item_widget.dart';
import 'package:cinema_scope/features/home/presentation/view/widget/movie_slider_widget.dart';
import 'package:cinema_scope/features/home/presentation/view/widget/movies_gride.dart';
import 'package:cinema_scope/features/home/presentation/view/widget/tv_slider_widget.dart';
import 'package:cinema_scope/features/home/presentation/view_model/Airing_Today_Tv/airing_today_tv_cubit.dart';
import 'package:cinema_scope/features/home/presentation/view_model/Coming_Soon_Movie/coming_soon_movie_cubit.dart';
import 'package:cinema_scope/features/home/presentation/view_model/Coming_Soon_Tv/coming_soon_tv_cubit.dart';
import 'package:cinema_scope/features/home/presentation/view_model/Now_Playing_movie/now_playing_move_cubit.dart';
import 'package:cinema_scope/features/home/presentation/view_model/Popular_Tv/popular_tv_cubit.dart';
import 'package:cinema_scope/features/home/presentation/view_model/Popular_movie/popular_movie_cubit.dart';
import 'package:cinema_scope/features/home/presentation/view_model/TopRated_Movie/top_rated_movie_cubit.dart';
import 'package:cinema_scope/features/home/presentation/view_model/TopRated_Tv/top_rated_tv_cubit.dart';
import 'package:cinema_scope/features/home/presentation/view_model/TvShow_trend/tv_show_trend_cubit.dart';
import 'package:cinema_scope/features/home/presentation/view_model/movie_trend/movies_trend_cubit.dart';
import 'package:cinema_scope/features/profile/presentation/cubit/settings_cubit.dart';
import 'package:cinema_scope/generated/l10n.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_toggle_switch/flutter_toggle_switch.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

// أضف Import ملف SettingsCubit هنا.

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final name = FirebaseAuth.instance.currentUser?.displayName;

  late final StreamSubscription<User?> _authSub;

  int _selectedIndex = 0;

  double get _listHeight => 240.h;

  String get _apiLanguage {
    final languageCode = context
        .read<SettingsCubit>()
        .state
        .locale
        .languageCode;

    return languageCode == 'ar' ? 'ar-SA' : 'en-US';
  }

  @override
  void initState() {
    super.initState();

    _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (!mounted) return;

      if (user == null) {
        context.go(AppRouter.login);
      }
    });
  }

  @override
  void dispose() {
    _authSub.cancel();
    super.dispose();
  }

  // --------------------------------------------------
  // SEE ALL NAVIGATION
  // --------------------------------------------------

  void _openNowPlayingMovies() {
    final language = _apiLanguage;

    final cubit = serviceLocator<NowPlayingMovieCubit>()
      ..getNowPlayingMovies(page: 1, language: language);

    void load(int p) =>
        cubit.getNowPlayingMovies(page: p, language: language);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<NowPlayingMovieCubit, NowPlayingMovieState>(
          title: S.of(context).tonightsPicks,
          cubit: cubit,
          builder: (context, state) => switch (state) {
            NowPlayingMovieSuccess() => PostersGrid(
                data: state.data.toPosterPage(),
                onPageSelected: load,
              ),
            NowPlayingMovieError() => PostersGrid(
                error: state.error,
                onPageSelected: load,
              ),
            _ => PostersGrid(onPageSelected: load),
          },
        ),
      ),
    );
  }

  void _openAiringTodayTv() {
    final language = _apiLanguage;

    final cubit = serviceLocator<AiringTodayTvCubit>()
      ..getAiringTodayTv(page: 1, language: language);

    void load(int p) =>
        cubit.getAiringTodayTv(page: p, language: language);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<AiringTodayTvCubit, AiringTodayTvState>(
          title: S.of(context).tonightsPicks,
          cubit: cubit,
          builder: (context, state) => switch (state) {
            AiringTodayTvSuccess() => PostersGrid(
                data: state.data.toPosterPage(),
                onPageSelected: load,
              ),
            AiringTodayTvError() => PostersGrid(
                error: state.error,
                onPageSelected: load,
              ),
            _ => PostersGrid(onPageSelected: load),
          },
        ),
      ),
    );
  }

  void _openTopRatedMovies() {
    final language = _apiLanguage;

    final cubit = serviceLocator<TopRatedMovieCubit>()
      ..getTopRatedMovie(page: 1, language: language);

    void load(int p) =>
        cubit.getTopRatedMovie(page: p, language: language);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<TopRatedMovieCubit, TopRatedMovieState>(
          title: S.of(context).topRated,
          cubit: cubit,
          builder: (context, state) => switch (state) {
            TopRatedMovieSuccess() => PostersGrid(
                data: state.data.toPosterPage(),
                onPageSelected: load,
              ),
            TopRatedMovieError() => PostersGrid(
                error: state.error,
                onPageSelected: load,
              ),
            _ => PostersGrid(onPageSelected: load),
          },
        ),
      ),
    );
  }

  void _openTopRatedTv() {
    final language = _apiLanguage;

    final cubit = serviceLocator<TopRatedTvCubit>()
      ..getTopRatedTv(page: 1, language: language);

    void load(int p) =>
        cubit.getTopRatedTv(page: p, language: language);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<TopRatedTvCubit, TopRatedTvState>(
          title: S.of(context).topRated,
          cubit: cubit,
          builder: (context, state) => switch (state) {
            TopRatedTvSuccess() => PostersGrid(
                data: state.data.toPosterPage(),
                onPageSelected: load,
              ),
            TopRatedTvError() => PostersGrid(
                error: state.error,
                onPageSelected: load,
              ),
            _ => PostersGrid(onPageSelected: load),
          },
        ),
      ),
    );
  }

  void _openPopularMovies() {
    final language = _apiLanguage;

    final cubit = serviceLocator<PopularMovieCubit>()
      ..getPopularMovies(page: 1, language: language);

    void load(int p) =>
        cubit.getPopularMovies(page: p, language: language);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<PopularMovieCubit, PopularMovieState>(
          title: S.of(context).popularRightNow,
          cubit: cubit,
          builder: (context, state) => switch (state) {
            PopularMovieSuccess() => PostersGrid(
                data: state.data.toPosterPage(),
                onPageSelected: load,
              ),
            PopularMovieError() => PostersGrid(
                error: state.error,
                onPageSelected: load,
              ),
            _ => PostersGrid(onPageSelected: load),
          },
        ),
      ),
    );
  }

  void _openPopularTv() {
    final language = _apiLanguage;

    final cubit = serviceLocator<PopularTvCubit>()
      ..getPopularTv(page: 1, language: language);

    void load(int p) =>
        cubit.getPopularTv(page: p, language: language);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<PopularTvCubit, PopularTvState>(
          title: S.of(context).popularRightNow,
          cubit: cubit,
          builder: (context, state) => switch (state) {
            PopularTvSuccess() => PostersGrid(
                data: state.data.toPosterPage(),
                onPageSelected: load,
              ),
            PopularTvError() => PostersGrid(
                error: state.error,
                onPageSelected: load,
              ),
            _ => PostersGrid(onPageSelected: load),
          },
        ),
      ),
    );
  }

  void _openComingSoonMovies() {
    final language = _apiLanguage;

    final cubit = serviceLocator<ComingSoonMovieCubit>()
      ..getComingSoonMovie(page: 1, language: language);

    void load(int p) =>
        cubit.getComingSoonMovie(page: p, language: language);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<ComingSoonMovieCubit, ComingSoonMovieState>(
          title: S.of(context).comingSoon,
          cubit: cubit,
          builder: (context, state) => switch (state) {
            ComingSoonMovieSuccess() => PostersGrid(
                data: state.data.toPosterPage(),
                onPageSelected: load,
              ),
            ComingSoonMovieError() => PostersGrid(
                error: state.error,
                onPageSelected: load,
              ),
            _ => PostersGrid(onPageSelected: load),
          },
        ),
      ),
    );
  }

  void _openComingSoonTv() {
    final language = _apiLanguage;

    final cubit = serviceLocator<ComingSoonTvCubit>()
      ..getComingSoonTv(page: 1, language: language);

    void load(int p) =>
        cubit.getComingSoonTv(page: p, language: language);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<ComingSoonTvCubit, ComingSoonTvState>(
          title: S.of(context).onTheAir,
          cubit: cubit,
          builder: (context, state) => switch (state) {
            ComingSoonTvSuccess() => PostersGrid(
                data: state.data.toPosterPage(),
                onPageSelected: load,
              ),
            ComingSoonTvError() => PostersGrid(
                error: state.error,
                onPageSelected: load,
              ),
            _ => PostersGrid(onPageSelected: load),
          },
        ),
      ),
    );
  }

  // --------------------------------------------------
  // RELOAD ALL DATA WHEN LANGUAGE CHANGES
  // --------------------------------------------------

  void _reloadAllData(
    BuildContext providerContext,
    String language,
  ) {
    providerContext.read<MoviesTrendCubit>()
        .getMoviesTrend(language: language);

    providerContext.read<TvShowTrendCubit>()
        .getTvShowTrend(language: language);

    providerContext.read<NowPlayingMovieCubit>()
        .getNowPlayingMovies(page: 1, language: language);

    providerContext.read<AiringTodayTvCubit>()
        .getAiringTodayTv(page: 1, language: language);

    providerContext.read<PopularMovieCubit>()
        .getPopularMovies(page: 1, language: language);

    providerContext.read<PopularTvCubit>()
        .getPopularTv(page: 1, language: language);

    providerContext.read<TopRatedMovieCubit>()
        .getTopRatedMovie(page: 1, language: language);

    providerContext.read<TopRatedTvCubit>()
        .getTopRatedTv(page: 1, language: language);

    providerContext.read<ComingSoonMovieCubit>()
        .getComingSoonMovie(page: 1, language: language);

    providerContext.read<ComingSoonTvCubit>()
        .getComingSoonTv(page: 1, language: language);
  }

  // --------------------------------------------------
  // BUILD
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final language = _apiLanguage;

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => serviceLocator<MovieDetailsCubit>(),
        ),
        BlocProvider(
          create: (_) => serviceLocator<MoviesTrendCubit>()
            ..getMoviesTrend(language: language),
        ),
        BlocProvider(
          create: (_) => serviceLocator<TvShowTrendCubit>(),
        ),
        BlocProvider(
          create: (_) => serviceLocator<NowPlayingMovieCubit>()
            ..getNowPlayingMovies(page: 1, language: language),
        ),
        BlocProvider(
          create: (_) => serviceLocator<AiringTodayTvCubit>(),
        ),
        BlocProvider(
          create: (_) => serviceLocator<PopularMovieCubit>()
            ..getPopularMovies(page: 1, language: language),
        ),
        BlocProvider(
          create: (_) => serviceLocator<PopularTvCubit>(),
        ),
        BlocProvider(
          create: (_) => serviceLocator<TopRatedMovieCubit>()
            ..getTopRatedMovie(page: 1, language: language),
        ),
        BlocProvider(
          create: (_) => serviceLocator<TopRatedTvCubit>(),
        ),
        BlocProvider(
          create: (_) => serviceLocator<ComingSoonMovieCubit>()
            ..getComingSoonMovie(page: 1, language: language),
        ),
        BlocProvider(
          create: (_) => serviceLocator<ComingSoonTvCubit>(),
        ),
      ],
      child: Builder(
        builder: (providerContext) {
          final l10n = S.of(providerContext);

          return BlocListener<SettingsCubit, SettingsState>(
            listenWhen: (previous, current) =>
                previous.locale.languageCode !=
                current.locale.languageCode,
            listener: (_, state) {
              final newLanguage =
                  state.locale.languageCode == 'ar' ? 'ar-SA' : 'en-US';

              _reloadAllData(providerContext, newLanguage);
            },
            child: Scaffold(
              body: SafeArea(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                      vertical: 10.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // HEADER
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.welcomeUser(name ?? ""),
                                  style: providerContext
                                      .theme.textTheme.titleSmall,
                                ),
                                5.verticalSpace,
                                Text(
                                  l10n.whatsYourScene,
                                  style: providerContext
                                      .theme.textTheme.titleMedium
                                      ?.copyWith(fontSize: 25),
                                ),
                              ],
                            ),
                            ClipOval(
                              child: Image.asset(
                                "assets/images/o3.jpg",
                                width: 44,
                                height: 44,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),

                        8.verticalSpace,

                        // MOVIES / TV TOGGLE
                        FlutterToggle(
                          initialLabelIndex: _selectedIndex,
                          totalSwitches: 2,
                          labels: [l10n.movies, l10n.tvShows],
                          semanticLabels: [l10n.movies, l10n.tvShows],
                          icons: const [Icons.movie, Icons.tv],
                          minWidth: 330.w,
                          minHeight: 80.h,
                          cornerRadius: 22,
                          animate: true,
                          animationDuration: 420,
                          slidingPill: true,
                          animationStyle: ToggleAnimationStyle.morph,
                          decorationStyle: ToggleDecorationStyle.aurora,
                          pillStyle: TogglePillStyle.liquid,
                          pillInset: const EdgeInsets.all(5),
                          pillElevation: 5,
                          iconSize: 15,
                          enableActiveShimmer: true,
                          enableIconWiggle: true,
                          hapticFeedback: true,
                          activeFgColor: Colors.white,
                          inactiveFgColor: const Color(0xFF475569),
                          inactiveBgColor: Colors.white,
                          activeBgColor: const [
                            Color(0xFF06B6D4),
                            Color(0xFF7C3AED),
                          ],
                          trackBorderColor: Colors.white70,
                          onToggle: (i) {
                            if (i == null) return;

                            setState(() => _selectedIndex = i);

                            if (i == 1) {
                              final tvTrendCubit =
                                  providerContext.read<TvShowTrendCubit>();

                              if (tvTrendCubit.state is TvShowTrendInitial) {
                                tvTrendCubit.getTvShowTrend(
                                  language: _apiLanguage,
                                );
                              }

                              final airingTodayTv =
                                  providerContext.read<AiringTodayTvCubit>();

                              if (airingTodayTv.state is AiringTodayTvInitial) {
                                airingTodayTv.getAiringTodayTv(
                                  language: _apiLanguage,
                                );
                              }

                              final popularTv =
                                  providerContext.read<PopularTvCubit>();

                              if (popularTv.state is PopularTvInitial) {
                                popularTv.getPopularTv(
                                  language: _apiLanguage,
                                );
                              }

                              final topRatedTv =
                                  providerContext.read<TopRatedTvCubit>();

                              if (topRatedTv.state is TopRatedTvInitial) {
                                topRatedTv.getTopRatedTv(
                                  language: _apiLanguage,
                                );
                              }

                              final comingSoonTv =
                                  providerContext.read<ComingSoonTvCubit>();

                              if (comingSoonTv.state is ComingSoonTvInitial) {
                                comingSoonTv.getComingSoonTv(
                                  language: _apiLanguage,
                                );
                              }
                            }
                          },
                        ),

                        15.verticalSpace,

                        // TRENDING SLIDER
                        if (_selectedIndex == 0)
                          BlocBuilder<MoviesTrendCubit, MoviesTrendState>(
                            builder: (context, state) => switch (state) {
                              MoviesTrendSuccess() => MovieSliderWidget(
                                  items: state.data,
                                ),
                              MoviesTrendError() => _SliderError(
                                  error: state.error,
                                  onRetry: () => context
                                      .read<MoviesTrendCubit>()
                                      .getMoviesTrend(
                                        language: _apiLanguage,
                                      ),
                                ),
                              _ => const _SliderSkeleton(),
                            },
                          )
                        else
                          BlocBuilder<TvShowTrendCubit, TvShowTrendState>(
                            builder: (context, state) => switch (state) {
                              TvShowTrendSuccess() => TvSliderWidget(
                                  items: state.data,
                                ),
                              TvShowTrendError() => _SliderError(
                                  error: state.error,
                                  onRetry: () => context
                                      .read<TvShowTrendCubit>()
                                      .getTvShowTrend(
                                        language: _apiLanguage,
                                      ),
                                ),
                              _ => const _SliderSkeleton(),
                            },
                          ),

                        10.verticalSpace,

                        _buildTonightPicks(providerContext),
                        10.verticalSpace,
                        _buildTopRated(providerContext),
                        10.verticalSpace,
                        _buildPopular(providerContext),
                        10.verticalSpace,
                        _buildComingSoon(providerContext),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // --------------------------------------------------
  // TONIGHT'S PICKS
  // --------------------------------------------------

  Widget _buildTonightPicks(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              S.of(context).tonightsPicks,
              style: context.theme.textTheme.titleMedium,
            ),
            TextButton(
              onPressed: () {
                if (_selectedIndex == 0) {
                  _openNowPlayingMovies();
                } else {
                  _openAiringTodayTv();
                }
              },
              child: Text(
                S.of(context).seeAll,
                style: context.theme.textTheme.titleSmall?.copyWith(
                  color: context.theme.highlightColor,
                ),
              ),
            ),
          ],
        ),
        10.verticalSpace,
        if (_selectedIndex == 0)
          BlocBuilder<NowPlayingMovieCubit, NowPlayingMovieState>(
            builder: (context, state) {
              if (state is NowPlayingMovieSuccess) {
                final movies = state.data.results;

                return SizedBox(
                  height: _listHeight,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: movies.length,
                    separatorBuilder: (_, _) => SizedBox(width: 8.w),
                    itemBuilder: (context, index) {
                      final movie = movies[index];

                      return ItemWidget(
                        imageUrl: movie.backdropPath,
                        name: movie.title,
                        rate: movie.voteAverage,
                        date: movie.releaseDate,
                        id: movie.id,
                        isMovie: true,
                      );
                    },
                  ),
                );
              }

              if (state is NowPlayingMovieError) {
                return ListItemError(
                  error: state.error,
                  onRetry: () => context
                      .read<NowPlayingMovieCubit>()
                      .getNowPlayingMovies(
                        page: 1,
                        language: _apiLanguage,
                      ),
                );
              }

              return const ListItemLoading();
            },
          )
        else
          BlocBuilder<AiringTodayTvCubit, AiringTodayTvState>(
            builder: (context, state) {
              if (state is AiringTodayTvSuccess) {
                final shows = state.data.results;

                return SizedBox(
                  height: _listHeight,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: shows.length,
                    separatorBuilder: (_, _) => SizedBox(width: 8.w),
                    itemBuilder: (context, index) {
                      final show = shows[index];

                      return ItemWidget(
                        imageUrl: show.backdropPath,
                        name: show.name,
                        rate: show.voteAverage,
                        date: show.firstAirDate,
                        id: show.id,
                        isMovie: false,
                      );
                    },
                  ),
                );
              }

              if (state is AiringTodayTvError) {
                return ListItemError(
                  error: state.error,
                  onRetry: () => context
                      .read<AiringTodayTvCubit>()
                      .getAiringTodayTv(
                        language: _apiLanguage,
                      ),
                );
              }

              return const ListItemLoading();
            },
          ),
      ],
    );
  }

  // --------------------------------------------------
  // TOP RATED
  // --------------------------------------------------

  Widget _buildTopRated(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              S.of(context).topRated,
              style: context.theme.textTheme.titleMedium,
            ),
            TextButton(
              onPressed: () {
                if (_selectedIndex == 0) {
                  _openTopRatedMovies();
                } else {
                  _openTopRatedTv();
                }
              },
              child: Text(
                S.of(context).seeAll,
                style: context.theme.textTheme.titleSmall?.copyWith(
                  color: context.theme.highlightColor,
                ),
              ),
            ),
          ],
        ),
        10.verticalSpace,
        if (_selectedIndex == 0)
          BlocBuilder<TopRatedMovieCubit, TopRatedMovieState>(
            builder: (context, state) {
              if (state is TopRatedMovieSuccess) {
                final movies = state.data.results;

                return SizedBox(
                  height: _listHeight,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: movies.length,
                    separatorBuilder: (_, _) => SizedBox(width: 8.w),
                    itemBuilder: (context, index) {
                      final movie = movies[index];

                      return ItemWidget(
                        imageUrl: movie.backdropPath,
                        name: movie.title,
                        rate: movie.voteAverage,
                        date: movie.releaseDate,
                        id: movie.id,
                        isMovie: true,
                      );
                    },
                  ),
                );
              }

              if (state is TopRatedMovieError) {
                return ListItemError(
                  error: state.error,
                  onRetry: () => context
                      .read<TopRatedMovieCubit>()
                      .getTopRatedMovie(
                        page: 1,
                        language: _apiLanguage,
                      ),
                );
              }

              return const ListItemLoading();
            },
          )
        else
          BlocBuilder<TopRatedTvCubit, TopRatedTvState>(
            builder: (context, state) {
              if (state is TopRatedTvSuccess) {
                final shows = state.data.results;

                return SizedBox(
                  height: _listHeight,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: shows.length,
                    separatorBuilder: (_, _) => SizedBox(width: 8.w),
                    itemBuilder: (context, index) {
                      final show = shows[index];

                      return ItemWidget(
                        imageUrl: show.backdropPath,
                        name: show.name,
                        rate: show.voteAverage,
                        date: show.firstAirDate,
                        id: show.id,
                        isMovie: false,
                      );
                    },
                  ),
                );
              }

              if (state is TopRatedTvError) {
                return ListItemError(
                  error: state.error,
                  onRetry: () => context
                      .read<TopRatedTvCubit>()
                      .getTopRatedTv(
                        language: _apiLanguage,
                      ),
                );
              }

              return const ListItemLoading();
            },
          ),
      ],
    );
  }

  // --------------------------------------------------
  // POPULAR
  // --------------------------------------------------

  Widget _buildPopular(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              S.of(context).popularRightNow,
              style: context.theme.textTheme.titleMedium,
            ),
            TextButton(
              onPressed: () {
                if (_selectedIndex == 0) {
                  _openPopularMovies();
                } else {
                  _openPopularTv();
                }
              },
              child: Text(
                S.of(context).seeAll,
                style: context.theme.textTheme.titleSmall?.copyWith(
                  color: context.theme.highlightColor,
                ),
              ),
            ),
          ],
        ),
        10.verticalSpace,
        if (_selectedIndex == 0)
          BlocBuilder<PopularMovieCubit, PopularMovieState>(
            builder: (context, state) {
              if (state is PopularMovieSuccess) {
                final movies = state.data.results;

                return SizedBox(
                  height: _listHeight,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: movies.length,
                    separatorBuilder: (_, _) => SizedBox(width: 8.w),
                    itemBuilder: (context, index) {
                      final movie = movies[index];

                      return ItemWidget(
                        imageUrl: movie.backdropPath,
                        name: movie.title,
                        rate: movie.voteAverage,
                        date: movie.releaseDate,
                        id: movie.id,
                        isMovie: true,
                      );
                    },
                  ),
                );
              }

              if (state is PopularMovieError) {
                return ListItemError(
                  error: state.error,
                  onRetry: () => context
                      .read<PopularMovieCubit>()
                      .getPopularMovies(
                        page: 1,
                        language: _apiLanguage,
                      ),
                );
              }

              return const ListItemLoading();
            },
          )
        else
          BlocBuilder<PopularTvCubit, PopularTvState>(
            builder: (context, state) {
              if (state is PopularTvSuccess) {
                final shows = state.data.results;

                return SizedBox(
                  height: _listHeight,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: shows.length,
                    separatorBuilder: (_, _) => SizedBox(width: 8.w),
                    itemBuilder: (context, index) {
                      final show = shows[index];

                      return ItemWidget(
                        imageUrl: show.backdropPath,
                        name: show.name,
                        rate: show.voteAverage,
                        date: show.firstAirDate,
                        id: show.id,
                        isMovie: false,
                      );
                    },
                  ),
                );
              }

              if (state is PopularTvError) {
                return ListItemError(
                  error: state.error,
                  onRetry: () => context
                      .read<PopularTvCubit>()
                      .getPopularTv(
                        language: _apiLanguage,
                      ),
                );
              }

              return const ListItemLoading();
            },
          ),
      ],
    );
  }

  // --------------------------------------------------
  // COMING SOON / ON THE AIR
  // --------------------------------------------------

  Widget _buildComingSoon(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              S.of(context).comingSoonOnTheAir,
              style: context.theme.textTheme.titleMedium,
            ),
            TextButton(
              onPressed: () {
                if (_selectedIndex == 0) {
                  _openComingSoonMovies();
                } else {
                  _openComingSoonTv();
                }
              },
              child: Text(
                S.of(context).seeAll,
                style: context.theme.textTheme.titleSmall?.copyWith(
                  color: context.theme.highlightColor,
                ),
              ),
            ),
          ],
        ),
        10.verticalSpace,
        if (_selectedIndex == 0)
          BlocBuilder<ComingSoonMovieCubit, ComingSoonMovieState>(
            builder: (context, state) {
              if (state is ComingSoonMovieSuccess) {
                final movies = state.data.results;

                return SizedBox(
                  height: _listHeight,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: movies.length,
                    separatorBuilder: (_, _) => SizedBox(width: 8.w),
                    itemBuilder: (context, index) {
                      final movie = movies[index];

                      return ItemWidget(
                        imageUrl: movie.backdropPath,
                        name: movie.title,
                        rate: movie.voteAverage,
                        date: movie.releaseDate,
                        id: movie.id,
                        isMovie: true,
                      );
                    },
                  ),
                );
              }

              if (state is ComingSoonMovieError) {
                return ListItemError(
                  error: state.error,
                  onRetry: () => context
                      .read<ComingSoonMovieCubit>()
                      .getComingSoonMovie(
                        page: 1,
                        language: _apiLanguage,
                      ),
                );
              }

              return const ListItemLoading();
            },
          )
        else
          BlocBuilder<ComingSoonTvCubit, ComingSoonTvState>(
            builder: (context, state) {
              if (state is ComingSoonTvSuccess) {
                final shows = state.data.results;

                return SizedBox(
                  height: _listHeight,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: shows.length,
                    separatorBuilder: (_, _) => SizedBox(width: 8.w),
                    itemBuilder: (context, index) {
                      final show = shows[index];

                      return ItemWidget(
                        imageUrl: show.backdropPath,
                        name: show.name,
                        rate: show.voteAverage,
                        date: show.firstAirDate,
                        id: show.id,
                        isMovie: false,
                      );
                    },
                  ),
                );
              }

              if (state is ComingSoonTvError) {
                return ListItemError(
                  error: state.error,
                  onRetry: () => context
                      .read<ComingSoonTvCubit>()
                      .getComingSoonTv(
                        language: _apiLanguage,
                      ),
                );
              }

              return const ListItemLoading();
            },
          ),
      ],
    );
  }
}

// --------------------------------------------------
// SLIDER SKELETON
// --------------------------------------------------

class _SliderSkeleton extends StatelessWidget {
  const _SliderSkeleton();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Skeletonizer.zone(
      effect: ShimmerEffect(
        baseColor: theme.hoverColor,
        highlightColor: theme.highlightColor.withValues(alpha: 0.35),
        duration: const Duration(milliseconds: 1500),
      ),
      child: Container(
        width: 342.w,
        height: 304.h,
        padding: EdgeInsets.all(18.w),
        decoration: BoxDecoration(
          color: theme.hoverColor,
          borderRadius: BorderRadius.circular(22.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Bone(
              width: 210.w,
              height: 22.h,
              borderRadius: BorderRadius.circular(12.r),
            ),
            12.verticalSpace,
            Bone(
              width: 135.w,
              height: 12.h,
              borderRadius: BorderRadius.circular(6.r),
            ),
            24.verticalSpace,
            Bone(
              width: 105.w,
              height: 36.h,
              borderRadius: BorderRadius.circular(12.r),
            ),
          ],
        ),
      ),
    );
  }
}

// --------------------------------------------------
// SLIDER ERROR
// --------------------------------------------------

class _SliderError extends StatelessWidget {
  const _SliderError({required this.error, required this.onRetry});

  final String error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Stack(
      alignment: Alignment.center,
      children: [
        const Opacity(opacity: 0.5, child: _SliderSkeleton()),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 24.w),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: theme.highlightColor.withValues(alpha: 0.5),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.wifi_off_rounded, color: theme.highlightColor),
              8.verticalSpace,
              Text(
                error,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.textTheme.bodyMedium?.color,
                ),
              ),
              TextButton(
                onPressed: onRetry,
                child: Text(
                  S.of(context).retry,
                  style: TextStyle(color: theme.highlightColor),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// --------------------------------------------------
// LIST ITEM LOADING
// --------------------------------------------------

class ListItemLoading extends StatelessWidget {
  const ListItemLoading({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Skeletonizer(
      enabled: true,
      effect: ShimmerEffect(
        baseColor: theme.hoverColor,
        highlightColor: theme.highlightColor.withValues(alpha: 0.35),
        duration: const Duration(milliseconds: 1500),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Row(
            spacing: 8.w,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(
              5,
              (index) => const ItemWidget(
                imageUrl: null,
                rate: 0,
                name: 'Loading title',
                date: '2025',
                id: null,
                isMovie: null,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------
// LIST ITEM ERROR
// --------------------------------------------------

class ListItemError extends StatelessWidget {
  const ListItemError({super.key, required this.error, this.onRetry});

  final String error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Stack(
      children: [
        const IgnorePointer(
          child: Opacity(opacity: 0.35, child: ListItemLoading()),
        ),
        Positioned.fill(
          child: Center(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 12.w),
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: theme.highlightColor.withValues(alpha: 0.5),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black38,
                    blurRadius: 18,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.wifi_off_rounded, color: theme.highlightColor),
                  10.horizontalSpace,
                  Flexible(
                    child: Text(
                      error,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  if (onRetry != null) ...[
                    8.horizontalSpace,
                    TextButton(
                      onPressed: onRetry,
                      child: Text(
                        S.of(context).retry,
                        style: TextStyle(color: theme.highlightColor),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
