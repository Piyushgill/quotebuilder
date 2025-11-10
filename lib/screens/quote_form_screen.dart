import 'package:flutter/material.dart';
import '../models/quote_item.dart';
import '../models/quote.dart';
import '../services/quote_storage.dart';
import '../widget/quote_item_row.dart';
import '../widget/total_summary_card.dart';
import 'quote_preview_screen.dart';
import 'saved_quotes_screen.dart';

class QuoteFormScreen extends StatefulWidget {
  const QuoteFormScreen({super.key});

  @override
  State<QuoteFormScreen> createState() => _QuoteFormScreenState();
}

class _QuoteFormScreenState extends State<QuoteFormScreen> {
  final _clientNameController = TextEditingController();
  final _clientAddressController = TextEditingController();
  final List<QuoteItem> _items = [];

  void _addItem() {
    setState(() {
      _items.add(QuoteItem(name: '', quantity: 1, rate: 0));
    });
  }

  void _removeItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
  }

  double get subtotal => _items.fold(0, (sum, i) => sum + ((i.rate - i.discount) * i.quantity));
  double get totalTax => _items.fold(0, (sum, i) => sum + i.tax);
  double get grandTotal => _items.fold(0, (sum, i) => sum + i.total);

  void _saveQuote(QuoteStatus status) async {
    final quote = Quote(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      clientName: _clientNameController.text,
      clientAddress: _clientAddressController.text,
      items: _items,
      status: status,
    );
    await QuoteStorage.saveQuote(quote);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Quote saved as ${status.name.toUpperCase()}')),
    );
  }

  void _goToPreview() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QuotePreviewScreen(
          clientName: _clientNameController.text,
          clientAddress: _clientAddressController.text,
          items: _items,
          subtotal: subtotal,
          tax: totalTax,
          total: grandTotal,
        ),
      ),
    );
  }

  void _viewSavedQuotes() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const SavedQuotesScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quote Builder'),
        actions: [
          IconButton(icon: const Icon(Icons.list), onPressed: _viewSavedQuotes)
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _clientNameController, decoration: const InputDecoration(labelText: 'Client Name')),
            TextField(controller: _clientAddressController, decoration: const InputDecoration(labelText: 'Client Address')),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Line Items', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ElevatedButton(onPressed: _addItem, child: const Text('+ Add Item')),
              ],
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _items.length,
              itemBuilder: (context, index) => QuoteItemRow(
                item: _items[index],
                onRemove: () => _removeItem(index),
                onChanged: (updatedItem) {
                  setState(() => _items[index] = updatedItem);
                },
              ),
            ),
            const SizedBox(height: 20),
            TotalSummaryCard(subtotal: subtotal, tax: totalTax, total: grandTotal),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text('Save Draft'),
                  onPressed: () => _saveQuote(QuoteStatus.draft),
                ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.send),
                  label: const Text('Send'),
                  onPressed: () => _saveQuote(QuoteStatus.sent),
                ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Accept'),
                  onPressed: () => _saveQuote(QuoteStatus.accepted),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: _goToPreview, child: const Text('Preview Quote')),
          ],
        ),
      ),
    );
  }
}
