import 'package:equatable/equatable.dart';
import 'package:my_stocks/features/watchlist/domain/entities/watchlist_item.dart';

class Watchlist extends Equatable {
  final String id;
  final String name;
  final List<WatchlistItem> items;

  const Watchlist({required this.id, required this.name, required this.items});

  Watchlist copyWith({String? id, String? name, List<WatchlistItem>? items}) {
    return Watchlist(
      id: id ?? this.id,
      name: name ?? this.name,
      items: items ?? this.items,
    );
  }

  @override
  List<Object?> get props => [id,items];
}