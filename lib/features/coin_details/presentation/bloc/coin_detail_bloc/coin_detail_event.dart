part of 'coin_detail_bloc.dart';

abstract class CoinDetailEvent {}

class FetchCoinEvent extends CoinDetailEvent {
  final int id;

  FetchCoinEvent({required this.id});
}
