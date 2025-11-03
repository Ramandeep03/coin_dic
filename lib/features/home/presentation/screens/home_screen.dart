import 'package:coin_dic/bloc/pagination_bloc/pagination_state.dart';
import 'package:coin_dic/entites/coin.dart';
import 'package:coin_dic/features/home/presentation/bloc/coin_bloc.dart';
import 'package:coin_dic/features/home/presentation/screens/widgets/coin_serach_delegate.dart';
import 'package:coin_dic/features/home/presentation/screens/widgets/home_body.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          "Crypto Coins",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: CoinSearchDelegate(),
                useRootNavigator: true,
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<CoinBloc, PaginationState<CryptoCoin>>(
        builder: (context, state) {
          if (state is PaginationInitialPageLoading<CryptoCoin>) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is PaginationError<CryptoCoin>) {
            return const Center(child: Text("Error loading data"));
          }

          if (state is PaginationLoaded<CryptoCoin> ||
              state is PaginationLoadingNextPage<CryptoCoin>) {
            final items =
                (state is PaginationLoaded<CryptoCoin>)
                    ? state.items
                    : (state is PaginationLoadingNextPage<CryptoCoin>)
                    ? state.previousItems
                    : <CryptoCoin>[];

            if (items.isEmpty) {
              return const Center(child: Text("No data available"));
            }

            return HomeBody(items: items);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
