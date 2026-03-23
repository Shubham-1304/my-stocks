import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_stocks/features/watchlist/domain/entities/watchlist_item.dart';

class ReorderableWatchlistCard extends StatelessWidget {
  const ReorderableWatchlistCard({super.key, required this.watchlistItem});

  final WatchlistItem watchlistItem;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white),
      padding: EdgeInsets.symmetric(horizontal: 8.w,),
      child: Row(
        children: [
          Icon(Icons.drag_handle, color: Colors.black,size: 24.sp,),
          SizedBox(width: 8.w,),
          Text(watchlistItem.displayName, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400, color: Colors.grey),),
          Spacer(),
          Icon(Icons.delete, color: Colors.black,size: 24.sp,),
        ],
      ),
    );
  }
}