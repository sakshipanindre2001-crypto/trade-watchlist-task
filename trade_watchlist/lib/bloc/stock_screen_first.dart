import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_watchlist/custom/customstocklistview.dart';
import 'stocklist_bloc.dart';

class StocklistScreenFirst extends StatelessWidget {
  const StocklistScreenFirst({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: const Text("Watchlist 1")),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<StocklistBloc, StockListState>(
              builder: (context, state) {
                return ReorderableListView.builder(
                  buildDefaultDragHandles: false, // remove black lines
                  itemCount: state.stocks.length,
                  onReorder: (oldIndex, newIndex) {
                    if (newIndex > oldIndex) {
                      newIndex -= 1;
                    }

                    context.read<StocklistBloc>().add(
                      ReorderStocks(oldIndex, newIndex),
                    );
                  },
                  itemBuilder: (context, index) {
                    final stock = state.stocks[index];

                    // return CustomStockListView(key: ValueKey(stock.id), stock: stock);
                    return ReorderableDragStartListener(
                      // for drag drop function
                      key: ValueKey(stock.id),
                      index: index,
                      child: CustomStockListView(stock: stock),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
