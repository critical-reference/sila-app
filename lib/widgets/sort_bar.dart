import 'package:flutter/material.dart';

class SortBar extends StatelessWidget {
  final String? selectedSort;
  final Function(String?) onSortChanged;

  const SortBar({
    super.key,
    required this.selectedSort,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: DropdownButtonFormField<String>(
        value: selectedSort,
        decoration: const InputDecoration(
          labelText: 'Sort by',
          border: OutlineInputBorder(),
        ),
        items: const [
          DropdownMenuItem(value: null, child: Text('Default')),
          DropdownMenuItem(value: 'date_asc', child: Text('Date ↑ (soonest first)')),
          DropdownMenuItem(value: 'date_desc', child: Text('Date ↓ (latest first)')),
          DropdownMenuItem(value: 'price_asc', child: Text('Price ↑ (low to high)')),
          DropdownMenuItem(value: 'price_desc', child: Text('Price ↓ (high to low)')),
        ],
        onChanged: onSortChanged,
      ),
    );
  }
}
