import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_stocks/features/watchlist/domain/entities/watchlist_item.dart';

class WatchlistCard extends StatelessWidget {
  const WatchlistCard({super.key, required this.watchlistItem});

  final WatchlistItem watchlistItem;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white),
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                watchlistItem.displayName,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              Text(
                watchlistItem.lastPrice.toStringAsFixed(2),
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: watchlistItem.change < 0 ? Colors.red : Colors.green,
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${watchlistItem.exchange != null ? '${watchlistItem.exchange!} | ' : ''} ${watchlistItem.segment}',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.normal,
                  color: Colors.grey,
                ),
              ),
              Text(
                '${watchlistItem.change.toStringAsFixed(2)} (${watchlistItem.changePercent.toStringAsFixed(2)}%)',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.normal,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
