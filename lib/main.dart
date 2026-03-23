import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_stocks/core/navigation/navigation_service.dart' as ns;
import 'package:my_stocks/core/navigation/route_generator.dart';
import 'package:my_stocks/core/navigation/app_routes.dart';
import 'package:my_stocks/features/watchlist/presentation/bloc/watchlist_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => WatchlistBloc()..add(LoadWatchlists())),
      ],
      child: ScreenUtilInit(
        child: SafeArea(
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              scaffoldBackgroundColor: Colors.white,
              indicatorColor: Colors.black,
              appBarTheme: AppBarTheme(backgroundColor: Colors.white),
              tabBarTheme: TabBarTheme(
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.black,
            ),
            ),
            navigatorKey: ns.NavigationService.instance.navigatorKey,
            onGenerateRoute: RouteGenerator.generateRoute,
            initialRoute: AppRoutes.watchlist,
          ),
        ),
      ),
    );
  }
}
