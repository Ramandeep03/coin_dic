import 'package:coin_dic/bloc/pagination_bloc/pagination_bloc.dart';
import 'package:coin_dic/entites/coin.dart';
import 'package:coin_dic/features/home/domain/usecase/fetch_coin_usecase.dart';

class CoinBloc extends PaginationBloc<CryptoCoin> {
  final FetchCoinUsecase fetchCoinUsecase;

  CoinBloc({super.pageSize, required this.fetchCoinUsecase});

  @override
  Future<List<CryptoCoin>> fetchItems({
    required int page,
    required int limit,
    Map<String, dynamic>? filters,
  }) async {
    final response = await fetchCoinUsecase.call(startFrom: (page - 1) * 10);

    return response.fold((failure) => [], (success) => success);
  }
}
