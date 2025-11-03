import 'dart:async';

import 'package:coin_dic/entites/coin.dart';
import 'package:coin_dic/enums/api_status.dart';
import 'package:coin_dic/features/coin_details/domain/usecase/fetch_coin_detail.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'coin_detail_event.dart';
part 'coin_detail_state.dart';

class CoinDetailBloc extends Bloc<CoinDetailEvent, CoinDetailState> {
  final FetchCoinDetail fetchCoinDetail;
  CoinDetailBloc(this.fetchCoinDetail) : super(CoinDetailState()) {
    on<FetchCoinEvent>(_fetchCoin);
  }

  FutureOr<void> _fetchCoin(
    FetchCoinEvent event,
    Emitter<CoinDetailState> emit,
  ) async {
    emit(state.copyWith(fetchCoinStatus: ApiStatus.loading()));
    var response = await fetchCoinDetail.call(id: event.id);

    response.fold(
      (error) {
        emit(state.copyWith(fetchCoinStatus: ApiStatus.failure(error)));
      },
      (success) {
        emit(state.copyWith(fetchCoinStatus: ApiStatus.success(success)));
      },
    );
  }
}
