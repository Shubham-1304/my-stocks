import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_stocks/features/watchlist/domain/entities/watchlist.dart';
import 'package:my_stocks/features/watchlist/domain/entities/watchlist_item.dart';
import 'package:my_stocks/features/watchlist/presentation/bloc/watchlist_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_stocks/features/watchlist/presentation/widgets/reorderable_watchlist.dart';
import 'package:my_stocks/core/navigation/navigation_service.dart' as ns;

class EditWatchlistScreen extends StatefulWidget {
  const EditWatchlistScreen({super.key, required this.watchlistId});

  final String watchlistId;

  @override
  State<EditWatchlistScreen> createState() => _EditWatchlistScreenState();
}

class _EditWatchlistScreenState extends State<EditWatchlistScreen> {
  Watchlist? watchlist;
  late List<WatchlistItem> _draftItems;
  @override
  void initState() {
    super.initState();
    final state = context.read<WatchlistBloc>().state;
    if (state is! WatchlistLoaded) return;
    watchlist = state.watchlists.firstWhere((w) => w.id == widget.watchlistId);
    _draftItems = List<WatchlistItem>.from(watchlist?.items ?? []);
  }

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;
      final item = _draftItems.removeAt(oldIndex);
      _draftItems.insert(newIndex, item);
    });
  }

  void _onSave() {
    context.read<WatchlistBloc>().add(
      SaveWatchlistOrder(
        watchlistId: widget.watchlistId,
        orderedItems: List<WatchlistItem>.from(_draftItems),
      ),
    );
    ns.NavigationService.instance.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Edit ${watchlist?.name ?? 'Watchlist'}",
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
        ),
      ),
      body: Stack(
        children: [
          ReorderableWatchlist(
            watchlistItems: _draftItems,
            onReorder: _onReorder,
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: EdgeInsets.all(8.r),
              child: ElevatedButton(
                onPressed: _onSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                ),
                child: Text(
                  "Save Watchlist",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
