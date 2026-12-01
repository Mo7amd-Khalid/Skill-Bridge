// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/authentication/data/datasource/contract/auth_remote_datasource.dart'
    as _i185;
import '../../features/authentication/data/datasource/contract/contributor_remote_datasource.dart'
    as _i989;
import '../../features/authentication/data/datasource/contract/local_datasource.dart'
    as _i121;
import '../../features/authentication/data/datasource/impl/auth_remote_datasource_impl.dart'
    as _i991;
import '../../features/authentication/data/datasource/impl/contributor_remote_datasource_impl.dart'
    as _i743;
import '../../features/authentication/data/datasource/impl/local_datasource_impl.dart'
    as _i422;
import '../../features/authentication/data/repo_impl/auth_repo_impl.dart'
    as _i967;
import '../../features/authentication/data/repo_impl/contributor_repo_impl.dart'
    as _i1053;
import '../../features/authentication/domain/repository/auth_repo.dart'
    as _i432;
import '../../features/authentication/domain/repository/contributor_repo.dart'
    as _i1038;
import '../../features/authentication/presentation/forget_password/cubit/cubit.dart'
    as _i860;
import '../../features/authentication/presentation/login/cubit/cubit.dart'
    as _i916;
import '../../features/authentication/presentation/register/cubit/cubit.dart'
    as _i406;
import '../../features/contributor_management/data/models/collaborator_model.dart'
    as _i37;
import '../../features/discover/presentation/cubit/cubit.dart' as _i145;
import '../../features/main_layout/presentation/cubit/cubit.dart' as _i230;
import '../../features/onboarding/presentation/cubit/cubit.dart' as _i1002;
import '../../features/profile/presentation/cubit/cubit.dart' as _i759;
import '../../features/project_management/presentation/create_project/cubit/cubit.dart'
    as _i126;
import '../../features/splash/presentation/cubit/cubit.dart' as _i998;
import 'provide_firebase.dart' as _i744;
import 'provide_sharedPreferences.dart' as _i1041;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final provideFirebase = _$ProvideFirebase();
    final provideSharedPreferences = _$ProvideSharedPreferences();
    gh.factory<_i974.CollectionReference<_i37.ContributorModel>>(
      () => provideFirebase.contributorsCollection(),
    );
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => provideSharedPreferences.provideShared(),
      preResolve: true,
    );
    gh.factory<_i145.DiscoverCubit>(() => _i145.DiscoverCubit());
    gh.factory<_i230.MainLayoutCubit>(() => _i230.MainLayoutCubit());
    gh.factory<_i126.CreateProjectCubit>(() => _i126.CreateProjectCubit());
    gh.lazySingleton<_i59.FirebaseAuth>(() => provideFirebase.firebaseAuth());
    gh.lazySingleton<_i974.FirebaseFirestore>(
      () => provideFirebase.firebaseFirestore(),
    );
    gh.factory<_i998.SplashCubit>(
      () => _i998.SplashCubit(
        gh<_i59.FirebaseAuth>(),
        gh<_i460.SharedPreferences>(),
      ),
    );
    gh.factory<_i1002.OnboardingCubit>(
      () => _i1002.OnboardingCubit(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i989.ContributorRemoteDatasource>(
      () => _i743.ContributorRemoteDatasourceImpl(
        gh<_i974.CollectionReference<_i37.ContributorModel>>(),
      ),
    );
    gh.factory<_i121.LocalDatasource>(
      () => _i422.LocalDatasourceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i185.AuthRemoteDatasource>(
      () => _i991.AuthRemoteDatasourceImpl(gh<_i59.FirebaseAuth>()),
    );
    gh.factory<_i1038.ContributorRepo>(
      () => _i1053.ContributorRepoImpl(gh<_i989.ContributorRemoteDatasource>()),
    );
    gh.factory<_i432.AuthRepo>(
      () => _i967.AuthRepoImpl(
        gh<_i185.AuthRemoteDatasource>(),
        gh<_i59.FirebaseAuth>(),
        gh<_i121.LocalDatasource>(),
      ),
    );
    gh.factory<_i406.RegisterCubit>(
      () => _i406.RegisterCubit(
        gh<_i432.AuthRepo>(),
        gh<_i1038.ContributorRepo>(),
        gh<_i59.FirebaseAuth>(),
      ),
    );
    gh.factory<_i860.ForgetPasswordCubit>(
      () => _i860.ForgetPasswordCubit(gh<_i432.AuthRepo>()),
    );
    gh.factory<_i916.LoginCubit>(() => _i916.LoginCubit(gh<_i432.AuthRepo>()));
    gh.factory<_i759.ProfileCubit>(
      () => _i759.ProfileCubit(gh<_i432.AuthRepo>()),
    );
    return this;
  }
}

class _$ProvideFirebase extends _i744.ProvideFirebase {}

class _$ProvideSharedPreferences extends _i1041.ProvideSharedPreferences {}
