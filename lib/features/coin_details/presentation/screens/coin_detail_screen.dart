import 'package:coin_dic/entites/coin.dart';
import 'package:coin_dic/features/coin_details/presentation/bloc/coin_detail_bloc/coin_detail_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoinDetailScreen extends StatelessWidget {
  const CoinDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: BlocBuilder<CoinDetailBloc, CoinDetailState>(
        builder: (context, state) {
          final status = state.fetchCoinStatus;

          if (status.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (status.isFailure) {
            return Center(
              child: Text(
                "Failed to load coin details: ${status.error?.toString() ?? ''}",
              ),
            );
          }

          if (status.isSuccess) {
            final coin = status.data as CryptoCoin;
            return _buildCoinDetail(coin);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildCoinDetail(CryptoCoin coin) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            coin.name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            "${coin.symbol.toUpperCase()} • \$${coin.price.toStringAsFixed(2)}",
            style: const TextStyle(fontSize: 18, color: Colors.black54),
          ),
          const SizedBox(height: 24),
          SizedBox(height: 200, child: _buildCandleChart(coin)),
        ],
      ),
    );
  }

  Widget _buildCandleChart(CryptoCoin coin) {
    final spots = List.generate(
      20,
      (i) => FlSpot(i.toDouble(), (coin.price + (i % 5 - 2) * 50).toDouble()),
    );

    return LineChart(
      LineChartData(
        backgroundColor: Colors.white,
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: const FlTitlesData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: Colors.blueAccent,
            barWidth: 3,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: Colors.blueAccent.withOpacity(0.2),
            ),
          ),
        ],
      ),
    );
  }
}
