import 'package:coin_dic/entites/coin.dart';
import 'package:coin_dic/enums/error.dart';
import 'package:coin_dic/features/home/domain/repository/coin_repository.dart';
import 'package:coin_dic/model/coin_model.dart';
import 'package:coin_dic/utils/dummy_data/dummy_coins.dart';
import 'package:dartz/dartz.dart';

class CoinApiRepository implements CoinRepository {
  @override
  Future<Either<AppErrorType, List<CryptoCoin>>> fetchCoin(
    int? startFrom,
    bool fetchAll,
  ) async {
    try {
      await Future.delayed(const Duration(seconds: 3));

      final start = startFrom ?? 0;
      final end =
          fetchAll
              ? dummyCryptoData.length
              : (start + 10) > dummyCryptoData.length
              ? dummyCryptoData.length
              : (start + 10);

      final data = dummyCryptoData.sublist(start, end);

      final coins = data.map((coin) => CryptoCoinModel.fromJson(coin)).toList();

      return Right(coins);
    } catch (e) {
      return Left(AppErrorType.unknown);
    }
  }
}
