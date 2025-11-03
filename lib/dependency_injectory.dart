import 'package:coin_dic/features/coin_details/data/repository_impl/coin_detail_repostitory_impl.dart';
import 'package:coin_dic/features/coin_details/domain/repository/coin_detail_repository.dart';
import 'package:coin_dic/features/coin_details/domain/usecase/fetch_coin_detail.dart';
import 'package:coin_dic/features/home/data/repository_impl.dart/coin_api_repositroy.dart';
import 'package:coin_dic/features/home/domain/usecase/fetch_coin_usecase.dart';
import 'package:get_it/get_it.dart';

GetIt getIt = GetIt.instance;

class DependencyInjectory {
  init() {
    getIt.registerLazySingleton<CoinApiRepository>(() => CoinApiRepository());

    getIt.registerLazySingleton<FetchCoinUsecase>(
      () => FetchCoinUsecase(getIt<CoinApiRepository>()),
    );

    getIt.registerLazySingleton<CoinDetailRepository>(
      () => CoinDetailRepostitoryImpl(),
    );

    getIt.registerLazySingleton(() => FetchCoinDetail(getIt()));
  }
}
