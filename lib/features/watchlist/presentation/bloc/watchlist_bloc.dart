import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:my_stocks/features/watchlist/data/mock/watchlist_mock.dart';
import 'package:my_stocks/features/watchlist/domain/entities/watchlist.dart';
import 'package:my_stocks/features/watchlist/domain/entities/watchlist_item.dart';

part 'watchlist_event.dart';
part 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(WatchlistInitial()) {
    on<LoadWatchlists>(_onLoad);
    on<SelectWatchlistTab>(_onSelectTab);
    on<SaveWatchlistOrder>(_onSaveOrder);
  }

  void _onLoad(LoadWatchlists event, Emitter<WatchlistState> emit) {
    emit(WatchlistLoaded(watchlists: mockWatchlists));
  }

  void _onSelectTab(SelectWatchlistTab event, Emitter<WatchlistState> emit) {
    if (state is! WatchlistLoaded) return;
    emit((state as WatchlistLoaded).copyWith(selectedIndex: event.index));
  }

  void _onSaveOrder(SaveWatchlistOrder event, Emitter<WatchlistState> emit) {
    if (state is! WatchlistLoaded) return;
    final loaded = state as WatchlistLoaded;

    final wIndex = loaded.watchlists.indexWhere((w) => w.id == event.watchlistId);
    if (wIndex == -1) return;

    final updatedWatchlists = List<Watchlist>.from(loaded.watchlists);
    updatedWatchlists[wIndex] = loaded.watchlists[wIndex].copyWith(items: event.orderedItems);

    emit(loaded.copyWith(watchlists: updatedWatchlists));
  }
}
