import 'package:intl/intl.dart';


final currency = NumberFormat.currency(locale: 'en_IN', symbol: '₹');

class QuoteItem {
  String name;
  int quantity;
  double rate;
  double discount;
  double taxPercent;

  QuoteItem({
    required this.name,
    required this.quantity,
    required this.rate,
    this.discount = 0,
    this.taxPercent = 0,
  });

  double get tax => ((rate - discount) * quantity) * (taxPercent / 100);

  double get total => ((rate - discount) * quantity) + tax;

  String get formattedTotal => currency.format(total);
}
