import 'package:coin_dic/entites/coin.dart';
import 'package:coin_dic/enums/error.dart';
import 'package:coin_dic/features/coin_details/domain/repository/coin_detail_repository.dart';
import 'package:coin_dic/model/coin_model.dart';
import 'package:coin_dic/utils/dummy_data/dummy_coins.dart';
import 'package:dartz/dartz.dart';

class CoinDetailRepostitoryImpl implements CoinDetailRepository {
  @override
  Future<Either<AppErrorType, CryptoCoin>> fetchCoin(int id) async {
    try {
      // Simulate a network delay
      await Future.delayed(const Duration(milliseconds: 300));

      if (id < 0 || id >= dummyCryptoData.length) {
        return Left(AppErrorType.unknown);
      }

      return Right(CryptoCoinModel.fromJson(dummyCryptoData[id]));
    } catch (e) {
      return const Left(AppErrorType.network);
    }
  }
}
