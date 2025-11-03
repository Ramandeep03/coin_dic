import 'package:coin_dic/entites/coin.dart';
import 'package:coin_dic/features/home/presentation/bloc/search_bloc/search_bloc.dart';
import 'package:coin_dic/features/home/presentation/bloc/search_bloc/search_event.dart';
import 'package:coin_dic/features/home/presentation/bloc/search_bloc/search_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CoinSearchDelegate extends SearchDelegate {
  @override
  String get searchFieldLabel => 'Search coins...';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
            context.read<SearchBloc>().add(ClearSearch());
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    context.read<SearchBloc>().add(SearchQueryChanged(query));

    return BlocBuilder<SearchBloc, SearchState>(
      builder: (context, state) {
        return state.status.when(
          initialOrLoading:
              () => const Center(child: CircularProgressIndicator()),
          success: (result) {
            if (result.isEmpty) {
              return const Center(child: Text('No results found'));
            }
            return _buildCoinList(context, result);
          },
          failure:
              (errorMessage) => Center(child: Text('Error: $errorMessage')),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    context.read<SearchBloc>().add(SearchQueryChanged(query));

    return BlocBuilder<SearchBloc, SearchState>(
      builder: (context, state) {
        if (state.status.isLoading) {
          return Center(child: CircularProgressIndicator());
        }
        if (!state.status.isSuccess) {
          return const Center(child: Text('Start typing to search...'));
        }
        return _buildCoinList(context, state.status.data!);
      },
    );
  }

  Widget _buildCoinList(BuildContext context, List<CryptoCoin> coins) {
    return ListView.builder(
      itemCount: coins.length,
      itemBuilder: (context, index) {
        final coin = coins[index];
        return ListTile(
          title: Text(coin.name),
          subtitle: Text(coin.symbol.toUpperCase()),
          trailing: Text('\$${coin.price.toStringAsFixed(2)}'),
          onTap: () {
            close(context, coin);
            context.push('/coin/$index');
          },
        );
      },
    );
  }
}
