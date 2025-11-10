import 'package:flutter/material.dart';
import '../models/quote.dart';
import '../services/quote_storage.dart';
import '../models/quote_item.dart';
import '../screens/quote_preview_screen.dart';
import 'package:intl/intl.dart';

final currency = NumberFormat.currency(locale: 'en_IN', symbol: '₹');

class SavedQuotesScreen extends StatefulWidget {
  const SavedQuotesScreen({super.key});
  @override
  State<SavedQuotesScreen> createState() => _SavedQuotesScreenState();
}

class _SavedQuotesScreenState extends State<SavedQuotesScreen> {
  List<Quote> _quotes = [];

  @override
  void initState() {
    super.initState();
    _loadQuotes();
  }

  Future<void> _loadQuotes() async {
    _quotes = await QuoteStorage.loadQuotes();
    setState(() {});
  }

  Future<void> _deleteQuote(String id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Quote'),
        content: const Text('Are you sure you want to delete this quote?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await QuoteStorage.deleteQuote(id);
      _loadQuotes(); // refresh list
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Quote deleted successfully')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Quotes')),
      body: _quotes.isEmpty
          ? const Center(child: Text('No saved quotes yet'))
          : ListView.builder(
        itemCount: _quotes.length,
        itemBuilder: (context, i) {
          final q = _quotes[i];
          return Card(
            margin:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            elevation: 2,
            child: ListTile(
              title: Text(q.clientName,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
              subtitle: Text(
                'Status: ${q.status.name.toUpperCase()}',
                style: const TextStyle(fontSize: 14),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(currency.format(q.total)),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteQuote(q.id),
                  ),
                ],
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => QuotePreviewScreen(
                    clientName: q.clientName,
                    clientAddress: q.clientAddress,
                    items: q.items,
                    subtotal: q.subtotal,
                    tax: q.totalTax,
                    total: q.total,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
