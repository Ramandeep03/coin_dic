import 'package:coin_dic/enums/api_status.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:coin_dic/features/home/domain/usecase/fetch_coin_usecase.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final FetchCoinUsecase fetchCoinUsecase;

  SearchBloc({required this.fetchCoinUsecase}) : super(const SearchState()) {
    on<SearchQueryChanged>(_onQueryChanged);
    on<ClearSearch>(_onClearSearch);
  }

  Future<void> _onQueryChanged(
    SearchQueryChanged event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(state.copyWith(status: ApiStatus.initial()));
      return;
    }

    emit(state.copyWith(status: ApiStatus.loading()));

    final result = await fetchCoinUsecase.call(fetchAll: true);

    result.fold(
      (error) => emit(state.copyWith(status: ApiStatus.failure(error))),
      (coins) {
        final filtered =
            coins
                .where(
                  (coin) =>
                      coin.name.toLowerCase().contains(
                        event.query.toLowerCase(),
                      ) ||
                      coin.symbol.toLowerCase().contains(
                        event.query.toLowerCase(),
                      ),
                )
                .toList();

        emit(state.copyWith(status: ApiStatus.success(filtered)));
      },
    );
  }

  void _onClearSearch(ClearSearch event, Emitter<SearchState> emit) {
    emit(const SearchState());
  }
}
