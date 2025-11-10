import 'package:flutter/material.dart';
import '../models/quote_item.dart';

class TotalSummaryCard extends StatelessWidget {
  final double subtotal;
  final double tax;
  final double total;

  const TotalSummaryCard({
    super.key,
    required this.subtotal,
    required this.tax,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Subtotal: ${currency.format(subtotal)}'),
            Text('Tax: ${currency.format(tax)}'),
            const Divider(),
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
