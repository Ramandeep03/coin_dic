part of 'coin_detail_bloc.dart';

class CoinDetailState extends Equatable {
  final ApiStatus<CryptoCoin> fetchCoinStatus;

  const CoinDetailState({this.fetchCoinStatus = const ApiStatus.initial()});

  @override
  List<Object?> get props => [fetchCoinStatus];

  CoinDetailState copyWith({ApiStatus<CryptoCoin>? fetchCoinStatus}) {
    return CoinDetailState(
      fetchCoinStatus: fetchCoinStatus ?? this.fetchCoinStatus,
    );
  }
}
