import 'package:coin_dic/bloc/pagination_bloc/pagination_event.dart';
import 'package:coin_dic/bloc/pagination_bloc/pagination_state.dart';
import 'package:coin_dic/entites/coin.dart';
import 'package:coin_dic/features/home/presentation/bloc/coin_bloc.dart';
import 'package:coin_dic/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomeBody extends StatefulWidget {
  final List<CryptoCoin> items;
  const HomeBody({super.key, required this.items});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  final LocalFavService favService = LocalFavService();
  List<String> favoriteCoins = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    _setupScrollListener();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadFavorites() async {
    favoriteCoins = await favService.getFavorites();
    setState(() {});
  }

  Future<void> _toggleFavorite(String symbol) async {
    await favService.toggleFavorite(symbol);
    _loadFavorites();
  }

  void _setupScrollListener() {
    _scrollController.addListener(() {
      final bloc = context.read<CoinBloc>();
      final state = bloc.state;

      // Trigger next page when near bottom
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          state is PaginationLoaded<CryptoCoin> &&
          !state.hasReachedEnd) {
        bloc.add(PaginationFetchNext());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CoinBloc>();
    final state = bloc.state;
    return RefreshIndicator(
      onRefresh: () async => context.read<CoinBloc>().add(PaginationRefresh()),
      child: ListView.separated(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        itemCount:
            widget.items.length +
            (state is PaginationLoadingNextPage<CryptoCoin> ? 1 : 0),
        separatorBuilder: (_, __) => const Divider(height: 0),
        itemBuilder: (context, index) {
          // Show loading indicator at end
          if (index >= widget.items.length) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            );
          }

          final coin = widget.items[index];
          final isFav = favoriteCoins.contains(coin.symbol);
          final changeColor = coin.change24h >= 0 ? Colors.green : Colors.red;

          return ListTile(
            onTap: () {
              context.go('/coin/$index');
            },
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            leading: CircleAvatar(
              backgroundColor: Colors.blueAccent.withOpacity(0.1),
              child: Text(
                coin.symbol.substring(0, 2).toUpperCase(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ),
            title: Text(
              coin.name,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              "\$${coin.price.toStringAsFixed(2)}",
              style: const TextStyle(color: Colors.black54),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "${coin.change24h.toStringAsFixed(2)}%",
                  style: TextStyle(
                    color: changeColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: Icon(
                    isFav ? Icons.star_rounded : Icons.star_border,
                    color: isFav ? Colors.amber : Colors.grey,
                  ),
                  onPressed: () => _toggleFavorite(coin.symbol),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
