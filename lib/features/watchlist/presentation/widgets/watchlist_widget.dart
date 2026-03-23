import 'package:flutter/material.dart';
import 'package:my_stocks/features/watchlist/domain/entities/watchlist_item.dart';
import 'package:my_stocks/features/watchlist/presentation/widgets/watchlist_card.dart';

class WatchlistWidget extends StatelessWidget {
  const WatchlistWidget({super.key, required this.watchlistItems});

  final List<WatchlistItem> watchlistItems;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder:
          (context, index) =>
              WatchlistCard(watchlistItem: watchlistItems[index]),
      separatorBuilder: (context, index) => Divider(color: Colors.grey),
      itemCount: watchlistItems.length,
    );
  }
}
