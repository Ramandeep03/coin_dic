import 'package:coin_dic/entites/coin.dart';

class CryptoCoinModel extends CryptoCoin {
  const CryptoCoinModel({
    required super.name,
    required super.symbol,
    required super.price,
    required super.change24h,
  });

  factory CryptoCoinModel.fromJson(Map<String, dynamic> json) {
    return CryptoCoinModel(
      name: json['name'],
      symbol: json['symbol'],
      price: (json['price'] as num).toDouble(),
      change24h: (json['change24h'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'symbol': symbol,
    'price': price,
    'change24h': change24h,
  };
}
