import 'package:flutter/material.dart';
import '../models/quote_item.dart';
import '../models/quote_item.dart' show currency;

class QuotePreviewScreen extends StatelessWidget {
  final String clientName;
  final String clientAddress;
  final List<QuoteItem> items;
  final double subtotal;
  final double tax;
  final double total;

  const QuotePreviewScreen({
    super.key,
    required this.clientName,
    required this.clientAddress,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quote Preview')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Client: $clientName', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Address: $clientAddress'),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return ListTile(
                    title: Text(item.name),
                    subtitle: Text('Qty: ${item.quantity}, Rate: ₹${item.rate}'),
                    trailing: Text(item.formattedTotal),
                  );
                },
              ),
            ),
            const Divider(),
            Text('Subtotal: ${currency.format(subtotal)}'),
            Text('Tax: ${currency.format(tax)}'),
            const SizedBox(height: 10),
            Text(
              'Grand Total: ${currency.format(total)}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
