class Stock {
  final String id;
  final String symbol;
  final String name;
  final double price;
  final double change;
  final double changePercent;

  Stock({
    required this.id,
    required this.symbol,
    required this.name,
    required this.price,
    required this.change,
    required this.changePercent,
  });
}

List<Stock> sampleStocks = [
  Stock(
    id: '1',
    symbol: "RELIANCE SEP 1370 PE",
    name: "NSE|Monthly",
    price: 2450.50,
    change: 25.30,
    changePercent: 1.04,
  ),
  Stock(
    id: '2',
    symbol: "ASIAN PAINT",
    name: "NSE|EQ",
    price: 3520.10,
    change: -15.20,
    changePercent: -0.43,
  ),
  Stock(
    id: '3',
    symbol: "RELIANCE SEP 1880 PE",
    name: "NSE | Monthly",
    price: 1480.75,
    change: 10.50,
    changePercent: 0.71,
  ),
  Stock(
    id: '4',
    symbol: "HDFCBANK",
    name: "NSE|EQ",
    price: 1650.00,
    change: -8.40,
    changePercent: -0.51,
  ),
  Stock(
    id: '5',
    symbol: "RELIANCE",
    name: "NSE|EQ",
    price: 1650.00,
    change: -8.40,
    changePercent: -0.51,
  ),
  Stock(
    id: '6',
    symbol: "NIFTY IT",
    name: "IDX",
    price: 1650.00,
    change: -8.40,
    changePercent: -0.51,
  ),
  Stock(
    id: '7',
    symbol: "MRF",
    name: "NSE|EQ",
    price: 1650.00,
    change: -8.40,
    changePercent: -0.51,
  ),
  Stock(
    id: '8',
    symbol: "MRF",
    name: "BSE|EQ",
    price: 1650.00,
    change: -8.40,
    changePercent: -0.51,
  ),
];
