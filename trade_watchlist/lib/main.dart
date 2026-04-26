import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_watchlist/bloc/stock_dash_screen.dart';
import 'package:trade_watchlist/bloc/stocklist_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => StocklistBloc(),
        child: const MarketDashboardScreen(),
      ),
    );
  }
}
