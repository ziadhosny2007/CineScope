import 'dart:async';
import 'package:cinema_scope/core/helper/context_extension.dart';
import 'package:cinema_scope/core/di/service_locator.dart';
import 'package:cinema_scope/core/routes/app_router.dart';
import 'package:cinema_scope/features/home/presentation/view/widget/item_widget.dart';
import 'package:cinema_scope/features/home/presentation/view/widget/movie_slider_widget.dart';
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
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_toggle_switch/flutter_toggle_switch.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final name = FirebaseAuth.instance.currentUser?.displayName;
  late final StreamSubscription<User?> _authSub;
  int _selectedIndex = 0; // 0 = Movies, 1 = TV Shows

  @override
  void initState() {
    super.initState();
    _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (!mounted) return;
      if (user == null) context.go(AppRouter.login);
    });
  }

  @override
  void dispose() {
    _authSub.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => serviceLocator<MoviesTrendCubit>()..getMoviesTrend(),
        ),
        // الـ TV مش بنحمله غير لما المستخدم يدوس عليه
        BlocProvider(create: (_) => serviceLocator<TvShowTrendCubit>()),
        BlocProvider(
          create: (_) =>
              serviceLocator<NowPlayingMovieCubit>()
                ..getNowPlayingMovies(page: 1),
        ),
        BlocProvider(create: (_) => serviceLocator<AiringTodayTvCubit>()),
        BlocProvider(
          create: (_) =>
              serviceLocator<PopularMovieCubit>()..getPopularMovies(page: 1),
        ),
        BlocProvider(create: (_) => serviceLocator<PopularTvCubit>()),
        BlocProvider(
          create: (_) =>
              serviceLocator<TopRatedMovieCubit>()..getTopRatedMovie(page: 1),
        ),
        BlocProvider(create: (_) => serviceLocator<TopRatedTvCubit>()),
        BlocProvider(
          create: (_) =>
              serviceLocator<ComingSoonMovieCubit>()..getComingSoonMovie(page: 1),
        ),
        BlocProvider(create: (_) => serviceLocator<ComingSoonTvCubit>()),
      ],
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            "Welcome ${name ?? ""}",
                            style: context.theme.textTheme.titleSmall,
                          ),
                          5.verticalSpace,
                          Text(
                            "What’s your scene?",
                            style: context.theme.textTheme.titleMedium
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
                  Builder(
                    builder: (context) {
                      return FlutterToggle(
                        initialLabelIndex: _selectedIndex,
                        totalSwitches: 2,
                        labels: const ['Movies', 'TV Shows'],
                        semanticLabels: const ['Movies', 'TV shows'],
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

                          // أول مرة بس نجيب الـ TV، بعد كده الداتا موجودة
                          if (i == 1) {
                            final tvTrendCubit = context
                                .read<TvShowTrendCubit>();
                            if (tvTrendCubit.state is TvShowTrendInitial) {
                              tvTrendCubit.getTvShowTrend();
                            }
                            final airingTodayTv = context
                                .read<AiringTodayTvCubit>();
                            if (airingTodayTv.state is AiringTodayTvInitial) {
                              airingTodayTv.getAiringTodayTv();
                            }
                            final popularTv = context.read<PopularTvCubit>();
                            if (popularTv.state is PopularTvInitial) {
                              popularTv.getPopularTv();
                            }
                            final topRatedTv = context.read<TopRatedTvCubit>();
                            if (topRatedTv.state is TopRatedTvInitial) {
                              topRatedTv.getTopRatedTv();
                            }
                            final comingSoonTv = context.read<ComingSoonTvCubit>();
                            if (comingSoonTv.state is ComingSoonTvInitial) {
                              comingSoonTv.getComingSoonTv();
                            }
                          }
                        },
                      );
                    },
                  ),
                  15.verticalSpace,
                  if (_selectedIndex == 0)
                    BlocBuilder<MoviesTrendCubit, MoviesTrendState>(
                      builder: (context, state) => switch (state) {
                        MoviesTrendSuccess() => MovieSliderWidget(
                          items: state.data,
                        ),
                        MoviesTrendError() => Text(state.error),
                        _ => const _SliderSkeleton(),
                      },
                    )
                  else
                    BlocBuilder<TvShowTrendCubit, TvShowTrendState>(
                      builder: (context, state) => switch (state) {
                        TvShowTrendSuccess() => TvSliderWidget(
                          items: state.data,
                        ),
                        TvShowTrendError() => Text(state.error),
                        _ => const _SliderSkeleton(),
                      },
                    ),
                  10.verticalSpace,

                  Builder(
                    builder: (context) {
                      return Column(
                        crossAxisAlignment: .start,
                        children: [
                          Row(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Text(
                                "Tonight’s picks",
                                style: context.theme.textTheme.titleMedium,
                              ),
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  "See all",
                                  style: context.theme.textTheme.titleSmall
                                      ?.copyWith(
                                        color: context.theme.highlightColor,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          10.verticalSpace,
                          if (_selectedIndex == 0)
                            BlocBuilder<
                              NowPlayingMovieCubit,
                              NowPlayingMovieState
                            >(
                              builder: (context, state) {
                                if (state is NowPlayingMovieSuccess) {
                                  final movies = state.data.results;

                                  return SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        for (final movie in movies)
                                          ItemWidget(
                                            imageUrl: movie.backdropPath,
                                            name: movie.title,
                                            rate: movie.voteAverage,
                                            date: movie.releaseDate,
                                          ),
                                      ],
                                    ),
                                  );
                                }
                                if (state is NowPlayingMovieError) {
                                  return Text(state.error);
                                }
                                return Skeletonizer.zone(
                                  enabled: true,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,

                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: List.generate(
                                        5,
                                        (_) => const ItemWidget(
                                          imageUrl: "",
                                          name: "",
                                          rate: 0,
                                          date: "",
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            )
                          else
                            BlocBuilder<AiringTodayTvCubit, AiringTodayTvState>(
                              builder: (context, state) {
                                if (state is AiringTodayTvSuccess) {
                                  final movies = state.data.results;

                                  return SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        for (final movie in movies)
                                          ItemWidget(
                                            imageUrl: movie.backdropPath,
                                            name: movie.name,
                                            rate: movie.voteAverage,
                                            date: movie.firstAirDate,
                                          ),
                                      ],
                                    ),
                                  );
                                }
                                if (state is AiringTodayTvError) {
                                  return Text(state.error);
                                }
                                return Skeletonizer.zone(
                                  enabled: true,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,

                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: List.generate(
                                        5,
                                        (_) => const ItemWidget(
                                          imageUrl: "",
                                          name: "",
                                          rate: 0,
                                          date: "",
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                        ],
                      );
                    },
                  ),
                  10.verticalSpace,
                  Builder(
                    builder: (context) {
                      return Column(
                        crossAxisAlignment: .start,
                        children: [
                          Row(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Text(
                                "Top Rated",
                                style: context.theme.textTheme.titleMedium,
                              ),
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  "See all",
                                  style: context.theme.textTheme.titleSmall
                                      ?.copyWith(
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

                                  return SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        for (final movie in movies)
                                          ItemWidget(
                                            imageUrl: movie.backdropPath,
                                            name: movie.title,
                                            rate: movie.voteAverage,
                                            date: movie.releaseDate,
                                          ),
                                      ],
                                    ),
                                  );
                                }
                                if (state is TopRatedMovieError) {
                                  return Text(state.error);
                                }
                                return Skeletonizer.zone(
                                  enabled: true,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,

                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: List.generate(
                                        5,
                                        (_) => const ItemWidget(
                                          imageUrl: "",
                                          name: "",
                                          rate: 0,
                                          date: "",
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            )
                          else
                            BlocBuilder<TopRatedTvCubit, TopRatedTvState>(
                              builder: (context, state) {
                                if (state is TopRatedTvSuccess) {
                                  final movies = state.data.results;

                                  return SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        for (final movie in movies)
                                          ItemWidget(
                                            imageUrl: movie.backdropPath,
                                            name: movie.name,
                                            rate: movie.voteAverage,
                                            date: movie.firstAirDate,
                                          ),
                                      ],
                                    ),
                                  );
                                }
                                if (state is TopRatedTvError) {
                                  return Text(state.error);
                                }
                                return Skeletonizer.zone(
                                  enabled: true,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,

                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: List.generate(
                                        5,
                                        (_) => const ItemWidget(
                                          imageUrl: "",
                                          name: "",
                                          rate: 0,
                                          date: "",
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                        ],
                      );
                    },
                  ),
                  10.verticalSpace,
                  Builder(
                    builder: (context) {
                      return Column(
                        crossAxisAlignment: .start,
                        children: [
                          Row(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Text(
                                "Popular now",
                                style: context.theme.textTheme.titleMedium,
                              ),
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  "See all",
                                  style: context.theme.textTheme.titleSmall
                                      ?.copyWith(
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

                                  return SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        for (final movie in movies)
                                          ItemWidget(
                                            imageUrl: movie.backdropPath,
                                            name: movie.title,
                                            rate: movie.voteAverage,
                                            date: movie.releaseDate,
                                          ),
                                      ],
                                    ),
                                  );
                                }
                                if (state is PopularMovieError) {
                                  return Text(state.error);
                                }
                                return Skeletonizer.zone(
                                  enabled: true,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,

                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: List.generate(
                                        5,
                                        (_) => const ItemWidget(
                                          imageUrl: "",
                                          name: "",
                                          rate: 0,
                                          date: "",
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            )
                          else
                            BlocBuilder<PopularTvCubit, PopularTvState>(
                              builder: (context, state) {
                                if (state is PopularTvSuccess) {
                                  final movies = state.data.results;

                                  return SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        for (final movie in movies)
                                          ItemWidget(
                                            imageUrl: movie.backdropPath,
                                            name: movie.name,
                                            rate: movie.voteAverage,
                                            date: movie.firstAirDate,
                                          ),
                                      ],
                                    ),
                                  );
                                }
                                if (state is PopularTvError) {
                                  return Text(state.error);
                                }
                                return Skeletonizer.zone(
                                  enabled: true,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,

                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: List.generate(
                                        5,
                                        (_) => const ItemWidget(
                                          imageUrl: "",
                                          name: "",
                                          rate: 0,
                                          date: "",
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                        ],
                      );
                    },
                  ),
                  10.verticalSpace,
                  Builder(
                    builder: (context) {
                      return Column(
                        crossAxisAlignment: .start,
                        children: [
                          Row(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Text(
                                "Coming soon / On the air",
                                style: context.theme.textTheme.titleMedium,
                              ),
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  "See all",
                                  style: context.theme.textTheme.titleSmall
                                      ?.copyWith(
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

                                  return SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        for (final movie in movies)
                                          ItemWidget(
                                            imageUrl: movie.backdropPath,
                                            name: movie.title,
                                            rate: movie.voteAverage,
                                            date: movie.releaseDate,
                                          ),
                                      ],
                                    ),
                                  );
                                }
                                if (state is ComingSoonMovieError) {
                                  return Text(state.error);
                                }
                                return Skeletonizer.zone(
                                  enabled: true,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,

                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: List.generate(
                                        5,
                                        (_) => const ItemWidget(
                                          imageUrl: "",
                                          name: "",
                                          rate: 0,
                                          date: "",
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            )
                          else
                            BlocBuilder<ComingSoonTvCubit, ComingSoonTvState>(
                              builder: (context, state) {
                                if (state is ComingSoonTvSuccess) {
                                  final movies = state.data.results;

                                  return SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        for (final movie in movies)
                                          ItemWidget(
                                            imageUrl: movie.backdropPath,
                                            name: movie.name,
                                            rate: movie.voteAverage,
                                            date: movie.firstAirDate,
                                          ),
                                      ],
                                    ),
                                  );
                                }
                                if (state is ComingSoonTvError) {
                                  return Text(state.error);
                                }
                                return Skeletonizer.zone(
                                  enabled: true,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      spacing: 8.w,

                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: List.generate(
                                        5,
                                        (_) => const ItemWidget(
                                          imageUrl: "",
                                          name: "",
                                          rate: 0,
                                          date: "",
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SliderSkeleton extends StatelessWidget {
  const _SliderSkeleton();

  @override
  Widget build(BuildContext context) {
    return Skeletonizer.zone(
      child: Bone(
        width: 342.w,
        height: 304.h,
        borderRadius: BorderRadius.circular(22.r),
      ),
    );
  }
}
