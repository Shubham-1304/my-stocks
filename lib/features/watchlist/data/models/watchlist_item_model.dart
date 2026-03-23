import 'package:my_stocks/features/watchlist/domain/entities/watchlist_item.dart';

class WatchlistItemModel extends WatchlistItem {
  const WatchlistItemModel({
    required super.id,
    required super.displayName,
    super.exchange,
    required super.segment,
    required super.instrumentType,
    required super.lastPrice,
    required super.change,
    required super.changePercent,
  });

  factory WatchlistItemModel.fromJson(Map<String, dynamic> json) {
    return WatchlistItemModel(
      id: json['id'],
      displayName: json['displayName'],
      exchange: json['exchange'],
      segment: json['segment'],
      instrumentType: json['instrumentType'],
      lastPrice: json['lastPrice'],
      change: json['change'],
      changePercent: json['changePercent'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'displayName': displayName,
      'exchange': exchange,
      'segment': segment,
      'instrumentType': instrumentType,
      'lastPrice': lastPrice,
      'change': change,
      'changePercent': changePercent,
    };
  }
}