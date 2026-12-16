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
import 'package:cinema_scope/features/home/data/api/home_api_imp.dart'
    as _i1066;
import 'package:cinema_scope/features/home/data/api/home_api_interface.dart'
    as _i990;
import 'package:cinema_scope/features/home/data/repo/home_data_source_imp.dart'
    as _i338;
import 'package:cinema_scope/features/home/data/repo/home_repo_imp.dart'
    as _i583;
import 'package:cinema_scope/features/home/domain/repo/home_data_souce_interface.dart'
    as _i909;
import 'package:cinema_scope/features/home/domain/repo/home_repo_interface.dart'
    as _i633;
import 'package:cinema_scope/features/home/domain/use_case/movies_trend_use_case.dart'
    as _i403;
import 'package:cinema_scope/features/home/presentation/view_model/movies_trend_cubit.dart'
    as _i811;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i990.HomeApiInterface>(() => _i1066.HomeApiImp());
    gh.factory<_i166.AuthDataSourceInterface>(() => _i227.AuthDataSourceImp());
    gh.factory<_i909.HomeDataSourceInterface>(
      () => _i338.HomeDataSourceImp(gh<_i990.HomeApiInterface>()),
    );
    gh.factory<_i623.AuthRepoInterface>(
      () => _i674.AuthRepoImp(gh<_i166.AuthDataSourceInterface>()),
    );
    gh.factory<_i633.HomeRepoInterface>(
      () => _i583.HomeRepoImp(gh<_i909.HomeDataSourceInterface>()),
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
    gh.factory<_i403.MoviesTrendUseCase>(
      () => _i403.MoviesTrendUseCase(gh<_i633.HomeRepoInterface>()),
    );
    gh.factory<_i811.MoviesTrendCubit>(
      () => _i811.MoviesTrendCubit(gh<_i403.MoviesTrendUseCase>()),
    );
    return this;
  }
}
