// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:cinema_scope/core/di/firebase_module.dart' as _i685;
import 'package:cinema_scope/core/di/prefs_module.dart' as _i474;
import 'package:cinema_scope/features/auth/data/repo/auth_data_source_imp.dart'
    as _i227;
import 'package:cinema_scope/features/auth/data/repo/auth_repo_imp.dart'
    as _i674;
import 'package:cinema_scope/features/auth/domain/repo/auth_data_source_interface.dart'
    as _i166;
import 'package:cinema_scope/features/auth/domain/repo/auth_repo_interface.dart'
    as _i623;
import 'package:cinema_scope/features/auth/domain/use_case/auth_sign_up_use_case.dart'
    as _i1061;
import 'package:cinema_scope/features/auth/domain/use_case/auth_sign_with_email.dart'
    as _i257;
import 'package:cinema_scope/features/auth/domain/use_case/auth_sign_with_google_use_case.dart'
    as _i568;
import 'package:cinema_scope/features/auth/presentation/view_model/auth_cubit_cubit.dart'
    as _i926;
import 'package:cinema_scope/features/details/data/api/details_api_imp.dart'
    as _i85;
import 'package:cinema_scope/features/details/data/api/details_api_interface.dart'
    as _i896;
import 'package:cinema_scope/features/details/data/repo/details_data_source_imp.dart'
    as _i987;
import 'package:cinema_scope/features/details/data/repo/details_repo_imp.dart'
    as _i956;
import 'package:cinema_scope/features/details/domain/repo/details_data_source_interface.dart'
    as _i816;
import 'package:cinema_scope/features/details/domain/repo/details_repo_interface.dart'
    as _i878;
import 'package:cinema_scope/features/details/domain/use_case/get_person_details_use_case.dart'
    as _i369;
import 'package:cinema_scope/features/details/domain/use_case/get_tv_season_details_use_case.dart'
    as _i726;
import 'package:cinema_scope/features/details/domain/use_case/get_tv_show_details_use_case.dart'
    as _i662;
import 'package:cinema_scope/features/details/domain/use_case/movie_details_use_case.dart'
    as _i96;
import 'package:cinema_scope/features/details/presentation/view_model/movie_details/movie_details_cubit.dart'
    as _i801;
import 'package:cinema_scope/features/details/presentation/view_model/person/person_details_cubit.dart'
    as _i310;
import 'package:cinema_scope/features/details/presentation/view_model/tv_details/tv_show_details_cubit.dart'
    as _i343;
import 'package:cinema_scope/features/details/presentation/view_model/tv_season_details/tv_season_details_cubit.dart'
    as _i239;
import 'package:cinema_scope/features/details/presentation/view_model/watchList/watchlist.dart'
    as _i585;
import 'package:cinema_scope/features/home/data/api/home_api_imp.dart' as _i158;
import 'package:cinema_scope/features/home/data/api/home_api_interface.dart'
    as _i391;
import 'package:cinema_scope/features/home/data/repo/home_data_source_imp.dart'
    as _i106;
import 'package:cinema_scope/features/home/data/repo/home_repo_imp.dart'
    as _i1042;
import 'package:cinema_scope/features/home/domain/repo/home_data_souce_interface.dart'
    as _i951;
import 'package:cinema_scope/features/home/domain/repo/home_repo_interface.dart'
    as _i415;
import 'package:cinema_scope/features/home/domain/use_case/airing_today_tv_use_case.dart'
    as _i803;
import 'package:cinema_scope/features/home/domain/use_case/coming_soon_movie_use_case.dart'
    as _i986;
import 'package:cinema_scope/features/home/domain/use_case/coming_soon_tv_use_case.dart'
    as _i1008;
import 'package:cinema_scope/features/home/domain/use_case/movies_trend_use_case.dart'
    as _i403;
import 'package:cinema_scope/features/home/domain/use_case/now_playing_use_case.dart'
    as _i802;
import 'package:cinema_scope/features/home/domain/use_case/popular_movie_use_case.dart'
    as _i549;
import 'package:cinema_scope/features/home/domain/use_case/popular_tv_use_case.dart'
    as _i806;
import 'package:cinema_scope/features/home/domain/use_case/top_rated_movie_use_case.dart'
    as _i461;
import 'package:cinema_scope/features/home/domain/use_case/top_rated_tv_use_case.dart'
    as _i367;
import 'package:cinema_scope/features/home/domain/use_case/tv_show_trend_use_case.dart'
    as _i571;
import 'package:cinema_scope/features/home/presentation/view_model/Airing_Today_Tv/airing_today_tv_cubit.dart'
    as _i574;
import 'package:cinema_scope/features/home/presentation/view_model/Coming_Soon_Movie/coming_soon_movie_cubit.dart'
    as _i426;
import 'package:cinema_scope/features/home/presentation/view_model/Coming_Soon_Tv/coming_soon_tv_cubit.dart'
    as _i966;
import 'package:cinema_scope/features/home/presentation/view_model/movie_trend/movies_trend_cubit.dart'
    as _i636;
import 'package:cinema_scope/features/home/presentation/view_model/Now_Playing_movie/now_playing_move_cubit.dart'
    as _i1063;
import 'package:cinema_scope/features/home/presentation/view_model/Popular_movie/popular_movie_cubit.dart'
    as _i541;
import 'package:cinema_scope/features/home/presentation/view_model/Popular_Tv/popular_tv_cubit.dart'
    as _i520;
import 'package:cinema_scope/features/home/presentation/view_model/TopRated_Movie/top_rated_movie_cubit.dart'
    as _i434;
import 'package:cinema_scope/features/home/presentation/view_model/TopRated_Tv/top_rated_tv_cubit.dart'
    as _i193;
import 'package:cinema_scope/features/home/presentation/view_model/TvShow_trend/tv_show_trend_cubit.dart'
    as _i477;
import 'package:cinema_scope/features/profile/data/datasources/profile_remote_data_source.dart'
    as _i900;
import 'package:cinema_scope/features/profile/data/repositories/profile_repository_impl.dart'
    as _i195;
import 'package:cinema_scope/features/profile/data/repositories/settings_repository_impl.dart'
    as _i228;
import 'package:cinema_scope/features/profile/domain/repositories/profile_repository.dart'
    as _i367;
import 'package:cinema_scope/features/profile/domain/repositories/settings_repository.dart'
    as _i873;
import 'package:cinema_scope/features/profile/domain/usecases/profile_usecases.dart'
    as _i813;
import 'package:cinema_scope/features/profile/presentation/cubit/account_cubit.dart'
    as _i331;
import 'package:cinema_scope/features/profile/presentation/cubit/profile_cubit.dart'
    as _i528;
import 'package:cinema_scope/features/profile/presentation/cubit/settings_cubit.dart'
    as _i187;
import 'package:cinema_scope/features/profile/presentation/cubit/stats_cubit.dart'
    as _i142;
import 'package:cinema_scope/features/watchList/data/repo/library_remote_data_source_imp.dart'
    as _i737;
import 'package:cinema_scope/features/watchList/data/repo/library_repository_impl.dart'
    as _i262;
import 'package:cinema_scope/features/watchList/domain/repo/library_remote_data_source_interface.dart'
    as _i365;
import 'package:cinema_scope/features/watchList/domain/repo/library_repository_interface.dart'
    as _i665;
import 'package:cinema_scope/features/watchList/domain/use_case/usecases.dart'
    as _i645;
import 'package:cinema_scope/features/watchList/presentation/view_model/watch_list_cubit.dart'
    as _i442;
import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final firebaseModule = _$FirebaseModule();
    final prefsModule = _$PrefsModule();
    gh.lazySingleton<_i974.FirebaseFirestore>(() => firebaseModule.firestore);
    gh.lazySingleton<_i59.FirebaseAuth>(() => firebaseModule.auth);
    gh.lazySingleton<_i460.SharedPreferencesAsync>(() => prefsModule.prefs);
    gh.lazySingleton<_i873.SettingsRepository>(
      () => _i228.SettingsRepositoryImpl(gh<_i460.SharedPreferencesAsync>()),
    );
    gh.factory<_i365.LibraryRemoteDataSource>(
      () => _i737.LibraryRemoteDataSourceImpl(
        gh<_i974.FirebaseFirestore>(),
        gh<_i59.FirebaseAuth>(),
      ),
    );
    gh.factory<_i896.DetailsApiInterface>(() => _i85.DetailsApiImp());
    gh.factory<_i816.DetailsDataSourceInterface>(
      () => _i987.DetailsDataSourceImp(gh<_i896.DetailsApiInterface>()),
    );
    gh.factory<_i391.HomeApiInterface>(() => _i158.HomeApiImp());
    gh.lazySingleton<_i900.ProfileRemoteDataSource>(
      () => _i900.ProfileRemoteDataSource(
        gh<_i59.FirebaseAuth>(),
        gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.factory<_i166.AuthDataSourceInterface>(() => _i227.AuthDataSourceImp());
    gh.factory<_i878.DetailsRepoInterface>(
      () => _i956.DetailsRepoImp(gh<_i816.DetailsDataSourceInterface>()),
    );
    gh.factory<_i369.GetPersonDetailsUseCase>(
      () => _i369.GetPersonDetailsUseCase(gh<_i878.DetailsRepoInterface>()),
    );
    gh.factory<_i187.SettingsCubit>(
      () => _i187.SettingsCubit(gh<_i873.SettingsRepository>()),
    );
    gh.factory<_i665.LibraryRepository>(
      () => _i262.LibraryRepositoryImpl(gh<_i365.LibraryRemoteDataSource>()),
    );
    gh.factory<_i310.PersonDetailsCubit>(
      () => _i310.PersonDetailsCubit(gh<_i369.GetPersonDetailsUseCase>()),
    );
    gh.factory<_i623.AuthRepoInterface>(
      () => _i674.AuthRepoImp(gh<_i166.AuthDataSourceInterface>()),
    );
    gh.factory<_i1061.SignUpWithEmailUseCase>(
      () => _i1061.SignUpWithEmailUseCase(gh<_i623.AuthRepoInterface>()),
    );
    gh.factory<_i257.SignInWithEmailUseCase>(
      () => _i257.SignInWithEmailUseCase(gh<_i623.AuthRepoInterface>()),
    );
    gh.factory<_i568.AuthSignWithGoogleUseCase>(
      () => _i568.AuthSignWithGoogleUseCase(gh<_i623.AuthRepoInterface>()),
    );
    gh.lazySingleton<_i367.ProfileRepository>(
      () => _i195.ProfileRepositoryImpl(gh<_i900.ProfileRemoteDataSource>()),
    );
    gh.factory<_i926.AuthCubit>(
      () => _i926.AuthCubit(
        gh<_i568.AuthSignWithGoogleUseCase>(),
        gh<_i257.SignInWithEmailUseCase>(),
        gh<_i1061.SignUpWithEmailUseCase>(),
      ),
    );
    gh.factory<_i951.HomeDataSourceInterface>(
      () => _i106.HomeDataSourceImp(gh<_i391.HomeApiInterface>()),
    );
    gh.factory<_i645.AddToList>(
      () => _i645.AddToList(gh<_i665.LibraryRepository>()),
    );
    gh.factory<_i645.RemoveFromList>(
      () => _i645.RemoveFromList(gh<_i665.LibraryRepository>()),
    );
    gh.factory<_i645.GetStatus>(
      () => _i645.GetStatus(gh<_i665.LibraryRepository>()),
    );
    gh.factory<_i645.GetWatchList>(
      () => _i645.GetWatchList(gh<_i665.LibraryRepository>()),
    );
    gh.factory<_i726.GetTvSeasonDetailsUseCase>(
      () => _i726.GetTvSeasonDetailsUseCase(gh<_i878.DetailsRepoInterface>()),
    );
    gh.factory<_i662.GetTvShowDetailsUseCase>(
      () => _i662.GetTvShowDetailsUseCase(gh<_i878.DetailsRepoInterface>()),
    );
    gh.factory<_i96.MovieDetailsUseCase>(
      () => _i96.MovieDetailsUseCase(gh<_i878.DetailsRepoInterface>()),
    );
    gh.factory<_i142.StatsCubit>(
      () => _i142.StatsCubit(gh<_i645.GetWatchList>()),
    );
    gh.lazySingleton<_i813.WatchProfile>(
      () => _i813.WatchProfile(gh<_i367.ProfileRepository>()),
    );
    gh.lazySingleton<_i813.UpdateName>(
      () => _i813.UpdateName(gh<_i367.ProfileRepository>()),
    );
    gh.lazySingleton<_i813.SendPasswordReset>(
      () => _i813.SendPasswordReset(gh<_i367.ProfileRepository>()),
    );
    gh.lazySingleton<_i813.SignOut>(
      () => _i813.SignOut(gh<_i367.ProfileRepository>()),
    );
    gh.lazySingleton<_i813.DeleteAccount>(
      () => _i813.DeleteAccount(gh<_i367.ProfileRepository>()),
    );
    gh.factory<_i343.TvShowDetailsCubit>(
      () => _i343.TvShowDetailsCubit(gh<_i662.GetTvShowDetailsUseCase>()),
    );
    gh.factory<_i331.AccountCubit>(
      () => _i331.AccountCubit(
        gh<_i813.SignOut>(),
        gh<_i813.DeleteAccount>(),
        gh<_i813.SendPasswordReset>(),
      ),
    );
    gh.factory<_i801.MovieDetailsCubit>(
      () => _i801.MovieDetailsCubit(gh<_i96.MovieDetailsUseCase>()),
    );
    gh.factory<_i415.HomeRepoInterface>(
      () => _i1042.HomeRepoImp(gh<_i951.HomeDataSourceInterface>()),
    );
    gh.factory<_i239.TvSeasonDetailsCubit>(
      () => _i239.TvSeasonDetailsCubit(gh<_i726.GetTvSeasonDetailsUseCase>()),
    );
    gh.factory<_i442.WatchlistCubit>(
      () => _i442.WatchlistCubit(
        gh<_i645.GetWatchList>(),
        gh<_i645.RemoveFromList>(),
      ),
    );
    gh.factory<_i585.MediaStatusCubit>(
      () => _i585.MediaStatusCubit(
        gh<_i645.GetStatus>(),
        gh<_i645.AddToList>(),
        gh<_i645.RemoveFromList>(),
      ),
    );
    gh.factory<_i528.ProfileCubit>(
      () =>
          _i528.ProfileCubit(gh<_i813.WatchProfile>(), gh<_i813.UpdateName>()),
    );
    gh.factory<_i803.AiringTodayTvUseCase>(
      () => _i803.AiringTodayTvUseCase(gh<_i415.HomeRepoInterface>()),
    );
    gh.factory<_i986.ComingSoonMovieUseCase>(
      () => _i986.ComingSoonMovieUseCase(gh<_i415.HomeRepoInterface>()),
    );
    gh.factory<_i1008.ComingSoonTvUseCase>(
      () => _i1008.ComingSoonTvUseCase(gh<_i415.HomeRepoInterface>()),
    );
    gh.factory<_i403.MoviesTrendUseCase>(
      () => _i403.MoviesTrendUseCase(gh<_i415.HomeRepoInterface>()),
    );
    gh.factory<_i802.NowPlayingUseCase>(
      () => _i802.NowPlayingUseCase(gh<_i415.HomeRepoInterface>()),
    );
    gh.factory<_i549.PopularMovieUseCase>(
      () => _i549.PopularMovieUseCase(gh<_i415.HomeRepoInterface>()),
    );
    gh.factory<_i806.PopularTvUseCase>(
      () => _i806.PopularTvUseCase(gh<_i415.HomeRepoInterface>()),
    );
    gh.factory<_i461.TopRatedMovieUseCase>(
      () => _i461.TopRatedMovieUseCase(gh<_i415.HomeRepoInterface>()),
    );
    gh.factory<_i367.TopRatedTvUseCase>(
      () => _i367.TopRatedTvUseCase(gh<_i415.HomeRepoInterface>()),
    );
    gh.factory<_i571.TvShowTrendUseCase>(
      () => _i571.TvShowTrendUseCase(gh<_i415.HomeRepoInterface>()),
    );
    gh.factory<_i1063.NowPlayingMovieCubit>(
      () => _i1063.NowPlayingMovieCubit(gh<_i802.NowPlayingUseCase>()),
    );
    gh.factory<_i574.AiringTodayTvCubit>(
      () => _i574.AiringTodayTvCubit(gh<_i803.AiringTodayTvUseCase>()),
    );
    gh.factory<_i193.TopRatedTvCubit>(
      () => _i193.TopRatedTvCubit(gh<_i367.TopRatedTvUseCase>()),
    );
    gh.factory<_i636.MoviesTrendCubit>(
      () => _i636.MoviesTrendCubit(gh<_i403.MoviesTrendUseCase>()),
    );
    gh.factory<_i426.ComingSoonMovieCubit>(
      () => _i426.ComingSoonMovieCubit(gh<_i986.ComingSoonMovieUseCase>()),
    );
    gh.factory<_i434.TopRatedMovieCubit>(
      () => _i434.TopRatedMovieCubit(gh<_i461.TopRatedMovieUseCase>()),
    );
    gh.factory<_i966.ComingSoonTvCubit>(
      () => _i966.ComingSoonTvCubit(gh<_i1008.ComingSoonTvUseCase>()),
    );
    gh.factory<_i541.PopularMovieCubit>(
      () => _i541.PopularMovieCubit(gh<_i549.PopularMovieUseCase>()),
    );
    gh.factory<_i477.TvShowTrendCubit>(
      () => _i477.TvShowTrendCubit(gh<_i571.TvShowTrendUseCase>()),
    );
    gh.factory<_i520.PopularTvCubit>(
      () => _i520.PopularTvCubit(gh<_i806.PopularTvUseCase>()),
    );
    return this;
  }
}

class _$FirebaseModule extends _i685.FirebaseModule {}

class _$PrefsModule extends _i474.PrefsModule {}
