import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_watchlist/model/stock.dart';

/// ---------------- STATE ----------------
class StockListState {
  final List<Stock> stocks;

  StockListState({required this.stocks}); //  stock comes from model
}

/// ---------------- EVENTS ----------------
abstract class StocklistEvent {}

class LoadStocks extends StocklistEvent {}

class ReorderStocks extends StocklistEvent {
  final int oldIndex;
  final int newIndex;

  ReorderStocks(this.oldIndex, this.newIndex);
}
//=======================================

class DeleteStock extends StocklistEvent {
  final Stock stock;

  DeleteStock(this.stock);
}

//===========================================
class SearchStock extends StocklistEvent {
  final String query;

  SearchStock(this.query);
}

/// =====================================================
class StocklistBloc extends Bloc<StocklistEvent, StockListState> {
  StocklistBloc() : super(StockListState(stocks: sampleStocks)) {
    on<LoadStocks>((event, emit) {
      emit(StockListState(stocks: sampleStocks));
    });

    on<ReorderStocks>((event, emit) {
      final list = List<Stock>.from(state.stocks);

      int newIndex = event.newIndex;

      if (newIndex > event.oldIndex) {
        newIndex -= 1;
      }

      final item = list.removeAt(event.oldIndex);
      list.insert(newIndex, item);

      emit(StockListState(stocks: list));
    });
    on<DeleteStock>((event, emit) {
      final updatedList = state.stocks
          .where((s) => s.id != event.stock.id)
          .toList();

      emit(StockListState(stocks: updatedList));
    });
    on<SearchStock>((event, emit) {
      final filtered = sampleStocks.where((stock) {
        return stock.symbol.toLowerCase().contains(event.query.toLowerCase()) ||
            stock.name.toLowerCase().contains(event.query.toLowerCase());
      }).toList();

      emit(StockListState(stocks: filtered));
    });
  }
}
