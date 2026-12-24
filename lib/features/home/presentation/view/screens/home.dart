import 'dart:async';
import 'package:cinema_scope/core/helper/context_extension.dart';
import 'package:cinema_scope/core/di/service_locator.dart';
import 'package:cinema_scope/core/routes/app_router.dart';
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

  void _openNowPlayingMovies() {
    final cubit = serviceLocator<NowPlayingMovieCubit>()
      ..getNowPlayingMovies(page: 1);

    void load(int p) => cubit.getNowPlayingMovies(page: p);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<NowPlayingMovieCubit, NowPlayingMovieState>(
          title: "Tonight’s picks",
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
    final cubit = serviceLocator<AiringTodayTvCubit>()
      ..getAiringTodayTv(page: 1);

    void load(int p) => cubit.getAiringTodayTv(page: p);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<AiringTodayTvCubit, AiringTodayTvState>(
          title: "Tonight’s picks",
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
    final cubit = serviceLocator<TopRatedMovieCubit>()
      ..getTopRatedMovie(page: 1);

    void load(int p) => cubit.getTopRatedMovie(page: p);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<TopRatedMovieCubit, TopRatedMovieState>(
          title: "Top Rated",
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
    final cubit = serviceLocator<TopRatedTvCubit>()..getTopRatedTv(page: 1);

    void load(int p) => cubit.getTopRatedTv(page: p);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<TopRatedTvCubit, TopRatedTvState>(
          title: "Top Rated",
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
    final cubit = serviceLocator<PopularMovieCubit>()
      ..getPopularMovies(page: 1);

    void load(int p) => cubit.getPopularMovies(page: p);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<PopularMovieCubit, PopularMovieState>(
          title: "Popular now",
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
    final cubit = serviceLocator<PopularTvCubit>()..getPopularTv(page: 1);

    void load(int p) => cubit.getPopularTv(page: p);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<PopularTvCubit, PopularTvState>(
          title: "Popular now",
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
    final cubit = serviceLocator<ComingSoonMovieCubit>()
      ..getComingSoonMovie(page: 1);

    void load(int p) => cubit.getComingSoonMovie(page: p);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<ComingSoonMovieCubit, ComingSoonMovieState>(
          title: "Coming soon",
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
    final cubit = serviceLocator<ComingSoonTvCubit>()..getComingSoonTv(page: 1);

    void load(int p) => cubit.getComingSoonTv(page: p);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SeeAll<ComingSoonTvCubit, ComingSoonTvState>(
          title: "On the air",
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
              serviceLocator<ComingSoonMovieCubit>()
                ..getComingSoonMovie(page: 1),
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
                            final comingSoonTv = context
                                .read<ComingSoonTvCubit>();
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
                                onPressed: () {
                                  if (_selectedIndex == 0) {
                                    _openNowPlayingMovies();
                                  } else {
                                    _openAiringTodayTv();
                                  }
                                },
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
                                return const ListItemLoading();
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
                                return const ListItemLoading();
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
                                onPressed: () {
                                  if (_selectedIndex == 0) {
                                    _openTopRatedMovies();
                                  } else {
                                    _openTopRatedTv();
                                  }
                                },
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
                                return const ListItemLoading();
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
                                return const ListItemLoading();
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
                                onPressed: () {
                                  if (_selectedIndex == 0) {
                                    _openPopularMovies();
                                  } else {
                                    _openPopularTv();
                                  }
                                },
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
                                return const ListItemLoading();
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
                                return const ListItemLoading();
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
                                onPressed: () {
                                  if (_selectedIndex == 0) {
                                    _openComingSoonMovies();
                                  } else {
                                    _openComingSoonTv();
                                  }
                                },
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
                              ComingSoonMovieCubit,
                              ComingSoonMovieState
                            >(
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
                                return const ListItemLoading();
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
                                return const ListItemLoading();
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

class ListItemLoading extends StatelessWidget {
  const ListItemLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      effect: const ShimmerEffect(
        baseColor: Color(0xFF1C1F26),
        highlightColor: Color(0xFF7C3AED),
        duration: Duration(milliseconds: 1500),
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
