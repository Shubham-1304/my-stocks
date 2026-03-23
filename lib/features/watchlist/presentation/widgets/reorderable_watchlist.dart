import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_stocks/features/watchlist/domain/entities/watchlist_item.dart';
import 'package:my_stocks/features/watchlist/presentation/widgets/reorderable_watchlist_card.dart';

class ReorderableWatchlist extends StatefulWidget {
  const ReorderableWatchlist({super.key, required this.watchlistItems, required this.onReorder});

  final List<WatchlistItem> watchlistItems;
  final void Function(int oldIndex, int newIndex) onReorder;


  @override
  State<ReorderableWatchlist> createState() => _ReorderableWatchlistState();
}

class _ReorderableWatchlistState extends State<ReorderableWatchlist> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 60.h),
      child: ReorderableListView.builder(
        itemBuilder: (context, index) {
          return Column(
            key: ValueKey(widget.watchlistItems[index].id),
            children: [
              ReorderableWatchlistCard(
                watchlistItem: widget.watchlistItems[index],
              ),
              SizedBox(height: 8.h,),
            Divider(color: Colors.grey),
            ],
          );
        },
        proxyDecorator: (child, index, animation) => ReorderableWatchlistCard(
            key: ValueKey(widget.watchlistItems[index].id),
            watchlistItem: widget.watchlistItems[index],
          ),
        itemCount: widget.watchlistItems.length,
        onReorder: widget.onReorder,
      ),
    );
  }
}
