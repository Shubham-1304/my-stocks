part of 'watchlist_bloc.dart';

sealed class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object> get props => [];
}

class LoadWatchlists extends WatchlistEvent {}

class SelectWatchlistTab extends WatchlistEvent {
  final int index;
  const SelectWatchlistTab(this.index);

  @override
  List<Object> get props => [index];
}

class SaveWatchlistOrder extends WatchlistEvent {
  final String watchlistId;
  final List<WatchlistItem> orderedItems;

  const SaveWatchlistOrder({
    required this.watchlistId,
    required this.orderedItems,
  });

  @override
  List<Object> get props => [watchlistId, orderedItems];
}