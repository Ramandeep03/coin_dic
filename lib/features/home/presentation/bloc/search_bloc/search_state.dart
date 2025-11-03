import 'package:coin_dic/entites/coin.dart';
import 'package:coin_dic/enums/api_status.dart';
import 'package:equatable/equatable.dart';

class SearchState extends Equatable {
  final ApiStatus<List<CryptoCoin>> status;

  const SearchState({this.status = const ApiStatus.initial()});

  SearchState copyWith({ApiStatus<List<CryptoCoin>>? status}) {
    return SearchState(status: status ?? this.status);
  }

  @override
  List<Object?> get props => [status];
}
