import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FilterBar extends StatefulWidget {
  final Function(Map<String, dynamic>) onFilterChanged;

  const FilterBar({super.key, required this.onFilterChanged});

  @override
  State<FilterBar> createState() => _FilterBarState();
}

class _FilterBarState extends State<FilterBar> {
  String? selectedCity;
  String? selectedSize;
  String? selectedType;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('events').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox();

        final docs = snapshot.data!.docs;

        final cities = docs
            .map((d) => (d['city'] ?? '').toString())
            .where((c) => c.isNotEmpty)
            .toSet()
            .toList();
        final sizes = ['Small (<20)', 'Medium (20-50)', 'Large (>50)'];
        final types = docs
            .map((d) => (d['type'] ?? '').toString())
            .where((t) => t.isNotEmpty)
            .toSet()
            .toList();

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 500; // phone breakpoint

              // Single dropdown builder so we don't repeat logic
              Widget buildCity() => DropdownButtonFormField<String>(
                    value: selectedCity,
                    decoration: const InputDecoration(labelText: 'City'),
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('All'),
                      ),
                      ...cities.map(
                        (c) => DropdownMenuItem(
                          value: c,
                          child: Text(c),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() => selectedCity = value);
                      widget.onFilterChanged({
                        'city': selectedCity,
                        'size': selectedSize,
                        'type': selectedType,
                      });
                    },
                  );

              Widget buildType() => DropdownButtonFormField<String>(
                    value: selectedType,
                    decoration: const InputDecoration(labelText: 'Type'),
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('All'),
                      ),
                      ...types.map(
                        (t) => DropdownMenuItem(
                          value: t,
                          child: Text(t),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() => selectedType = value);
                      widget.onFilterChanged({
                        'city': selectedCity,
                        'size': selectedSize,
                        'type': selectedType,
                      });
                    },
                  );

              Widget buildSize() => DropdownButtonFormField<String>(
                    value: selectedSize,
                    decoration: const InputDecoration(labelText: 'Size'),
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('All'),
                      ),
                      ...sizes.map(
                        (s) => DropdownMenuItem(
                          value: s,
                          child: Text(s),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() => selectedSize = value);
                      widget.onFilterChanged({
                        'city': selectedCity,
                        'size': selectedSize,
                        'type': selectedType,
                      });
                    },
                  );

              if (isNarrow) {
                // 📱 Phone: stack vertically (no overflow)
                return Column(
                  children: [
                    buildCity(),
                    const SizedBox(height: 8),
                    buildType(),
                    const SizedBox(height: 8),
                    buildSize(),
                  ],
                );
              } else {
                // 💻 Wider: keep them in a row
                return Row(
                  children: [
                    Expanded(child: buildCity()),
                    const SizedBox(width: 10),
                    Expanded(child: buildType()),
                    const SizedBox(width: 10),
                    Expanded(child: buildSize()),
                  ],
                );
              }
            },
          ),
        );
      },
    );
  }
}
