// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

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
import 'package:cinema_scope/features/home/domain/use_case/movies_trend_use_case.dart'
    as _i403;
import 'package:cinema_scope/features/home/domain/use_case/now_playing_use_case.dart'
    as _i802;
import 'package:cinema_scope/features/home/domain/use_case/tv_show_trend_use_case.dart'
    as _i571;
import 'package:cinema_scope/features/home/presentation/view_model/movie_trend/movies_trend_cubit.dart'
    as _i636;
import 'package:cinema_scope/features/home/presentation/view_model/TvShow_trend/tv_show_trend_cubit.dart'
    as _i477;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i391.HomeApiInterface>(() => _i158.HomeApiImp());
    gh.factory<_i166.AuthDataSourceInterface>(() => _i227.AuthDataSourceImp());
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
    gh.factory<_i415.HomeRepoInterface>(
      () => _i1042.HomeRepoImp(gh<_i951.HomeDataSourceInterface>()),
    );
    gh.factory<_i403.MoviesTrendUseCase>(
      () => _i403.MoviesTrendUseCase(gh<_i415.HomeRepoInterface>()),
    );
    gh.factory<_i802.NowPlayingUseCase>(
      () => _i802.NowPlayingUseCase(gh<_i415.HomeRepoInterface>()),
    );
    gh.factory<_i571.TvShowTrendUseCase>(
      () => _i571.TvShowTrendUseCase(gh<_i415.HomeRepoInterface>()),
    );
    gh.factory<_i636.MoviesTrendCubit>(
      () => _i636.MoviesTrendCubit(gh<_i403.MoviesTrendUseCase>()),
    );
    gh.factory<_i477.TvShowTrendCubit>(
      () => _i477.TvShowTrendCubit(gh<_i571.TvShowTrendUseCase>()),
    );
    return this;
  }
}
