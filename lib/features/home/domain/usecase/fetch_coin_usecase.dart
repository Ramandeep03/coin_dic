import 'package:coin_dic/entites/coin.dart';
import 'package:coin_dic/enums/error.dart';
import 'package:coin_dic/features/home/domain/repository/coin_repository.dart';
import 'package:dartz/dartz.dart';

class FetchCoinUsecase {
  final CoinRepository repository;

  const FetchCoinUsecase(this.repository);

  Future<Either<AppErrorType, List<CryptoCoin>>> call({
    int? startFrom,
    bool fetchAll = false,
  }) {
    return repository.fetchCoin(startFrom, fetchAll);
  }
}
