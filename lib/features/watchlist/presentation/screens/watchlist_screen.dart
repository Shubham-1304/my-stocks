import 'package:flutter/material.dart';
import 'package:my_stocks/features/watchlist/presentation/widgets/watchlist_tab_widget.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WatchlistTabWidget(),
    );
  }
}