import 'package:coin_dic/entites/coin.dart';
import 'package:coin_dic/enums/error.dart';
import 'package:coin_dic/features/coin_details/domain/repository/coin_detail_repository.dart';
import 'package:dartz/dartz.dart';

class FetchCoinDetail {
  final CoinDetailRepository repository;

  const FetchCoinDetail(this.repository);

  Future<Either<AppErrorType, CryptoCoin>> call({required int id}) {
    return repository.fetchCoin(id);
  }
}
