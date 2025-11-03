import 'package:coin_dic/entites/coin.dart';
import 'package:coin_dic/enums/error.dart';
import 'package:dartz/dartz.dart';

abstract class CoinRepository {
  Future<Either<AppErrorType, List<CryptoCoin>>> fetchCoin(
    int? startFrom,
    bool fetchAll,
  );
}
