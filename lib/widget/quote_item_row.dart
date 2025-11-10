import 'package:flutter/material.dart';
import '../models/quote_item.dart';

class QuoteItemRow extends StatelessWidget {
  final QuoteItem item;
  final VoidCallback onRemove;
  final ValueChanged<QuoteItem> onChanged;

  const QuoteItemRow({
    super.key,
    required this.item,
    required this.onRemove,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Item Name'),
              onChanged: (v) => onChanged(item..name = v),
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(labelText: 'Qty'),
                    keyboardType: TextInputType.number,
                    onChanged: (v) => onChanged(item..quantity = int.tryParse(v) ?? 1),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(labelText: 'Rate'),
                    keyboardType: TextInputType.number,
                    onChanged: (v) => onChanged(item..rate = double.tryParse(v) ?? 0),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(labelText: 'Discount'),
                    keyboardType: TextInputType.number,
                    onChanged: (v) => onChanged(item..discount = double.tryParse(v) ?? 0),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(labelText: 'Tax %'),
                    keyboardType: TextInputType.number,
                    onChanged: (v) => onChanged(item..taxPercent = double.tryParse(v) ?? 0),
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Text('Total: ${item.formattedTotal}', style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onRemove,
                icon: const Icon(Icons.delete, color: Colors.red),
                label: const Text('Remove'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
