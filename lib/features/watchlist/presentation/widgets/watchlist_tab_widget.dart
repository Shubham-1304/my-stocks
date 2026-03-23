import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_stocks/core/navigation/app_routes.dart';
import 'package:my_stocks/features/watchlist/presentation/bloc/watchlist_bloc.dart';
import 'package:my_stocks/features/watchlist/presentation/widgets/watchlist_widget.dart';
import 'package:my_stocks/core/navigation/navigation_service.dart' as ns;

class WatchlistTabWidget extends StatefulWidget {
  const WatchlistTabWidget({super.key});

  @override
  State<WatchlistTabWidget> createState() => _WatchlistTabWidgetState();
}

class _WatchlistTabWidgetState extends State<WatchlistTabWidget>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _tabCount = 0;

  @override
  void initState() {
    super.initState();
    final state = context.read<WatchlistBloc>().state;
    final count = state is WatchlistLoaded ? state.watchlists.length : 0;
    final initialIndex = state is WatchlistLoaded ? state.selectedIndex : 0;
    _tabCount = count;
    _tabController = TabController(
      length: count,
      vsync: this,
      initialIndex: initialIndex,
    );
    _tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    final state = context.read<WatchlistBloc>().state;
    if (state is WatchlistLoaded &&
        state.selectedIndex != _tabController.index) {
      context.read<WatchlistBloc>().add(
        SelectWatchlistTab(_tabController.index),
      );
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WatchlistBloc, WatchlistState>(
      listenWhen: (prev, curr) {
        if (prev is! WatchlistLoaded || curr is! WatchlistLoaded) return false;
        return prev.selectedIndex != curr.selectedIndex;
      },
      listener: (context, state) {
        if (state is WatchlistLoaded &&
            _tabController.index != state.selectedIndex) {
          _tabController.animateTo(state.selectedIndex);
        }
      },
      builder: (context, state) {
        if (state is! WatchlistLoaded) return const SizedBox.shrink();
        if (_tabCount != state.watchlists.length) {
          _tabController.removeListener(_onTabChanged);
          _tabController.dispose();
          _tabCount = state.watchlists.length;
          _tabController = TabController(
            length: _tabCount,
            vsync: this,
            initialIndex: state.selectedIndex.clamp(0, _tabCount - 1),
          );
          _tabController.addListener(_onTabChanged);
        }
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TabBar(
              controller: _tabController,
              tabs: state.watchlists.map((w) => Tab(text: w.name)).toList(),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children:
                    state.watchlists
                        .map(
                          (w) => Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                                  child: ElevatedButton(
                                    onPressed: () {
                                      ns.NavigationService.instance.navigateTo(
                                        AppRoutes.watchlistEdit,
                                        arguments: w.id,
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.grey[200],
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8.w,
                                        vertical: 8.h,
                                      ),
                                      minimumSize: Size.zero,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(6.r),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.tune,
                                          size: 16.sp,
                                          color: Colors.black,
                                        ),
                                        SizedBox(width: 4.w),
                                        Text(
                                          'Sort by',
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.normal,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                 Divider(color: Colors.grey),
                                Expanded(
                                  child: WatchlistWidget(watchlistItems: w.items),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
              ),
            ),
          ],
        );
      },
    );
  }
}
