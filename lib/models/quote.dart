import 'quote_item.dart';

enum QuoteStatus { draft, sent, accepted }

class Quote {
  String id;
  String clientName;
  String clientAddress;
  List<QuoteItem> items;
  QuoteStatus status;
  DateTime createdAt;

  Quote({
    required this.id,
    required this.clientName,
    required this.clientAddress,
    required this.items,
    this.status = QuoteStatus.draft,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  double get subtotal => items.fold(0, (sum, i) => sum + ((i.rate - i.discount) * i.quantity));
  double get totalTax => items.fold(0, (sum, i) => sum + i.tax);
  double get total => items.fold(0, (sum, i) => sum + i.total);

  Map<String, dynamic> toJson() => {
    'id': id,
    'clientName': clientName,
    'clientAddress': clientAddress,
    'status': status.name,
    'createdAt': createdAt.toIso8601String(),
    'items': items
        .map((i) => {
      'name': i.name,
      'quantity': i.quantity,
      'rate': i.rate,
      'discount': i.discount,
      'taxPercent': i.taxPercent,
    })
        .toList(),
  };

  static Quote fromJson(Map<String, dynamic> json) => Quote(
    id: json['id'],
    clientName: json['clientName'],
    clientAddress: json['clientAddress'],
    status: QuoteStatus.values.firstWhere((e) => e.name == json['status']),
    createdAt: DateTime.parse(json['createdAt']),
    items: (json['items'] as List)
        .map((i) => QuoteItem(
      name: i['name'],
      quantity: i['quantity'],
      rate: (i['rate'] as num).toDouble(),
      discount: (i['discount'] as num).toDouble(),
      taxPercent: (i['taxPercent'] as num).toDouble(),
    ))
        .toList(),
  );
}
