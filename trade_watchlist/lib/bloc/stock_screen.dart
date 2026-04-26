import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_watchlist/custom/customstocklistview.dart';
import 'stocklist_bloc.dart';

class StocklistScreen extends StatelessWidget {
  const StocklistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Watchlist 1")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (value) {
                context.read<StocklistBloc>().add(SearchStock(value));
              },
              decoration: InputDecoration(
                hintText: "Search stocks...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          //],
          // ),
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
                      child: CustomStockListView(
                        stock: stock,
                        onDelete: () {
                          context.read<StocklistBloc>().add(DeleteStock(stock));
                        },
                      ),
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
