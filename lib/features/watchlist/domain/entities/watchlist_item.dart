import 'package:equatable/equatable.dart';

class WatchlistItem extends Equatable {
  const WatchlistItem({
    required this.id,
    required this.displayName,
    this.exchange,
    required this.segment,
    required this.instrumentType,
    required this.lastPrice,
    required this.change,
    required this.changePercent,
  });

  final String id;
  final String displayName;
  final String? exchange;
  final String segment;
  final String instrumentType;
  final double lastPrice;
  final double change;
  final double changePercent;

  @override
  List<Object?> get props => [id];
}