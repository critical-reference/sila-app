import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../widgets/search_bar.dart';
import '../widgets/filter_bar.dart';
import '../widgets/sort_bar.dart';
import 'event_details_screen.dart';
import '../widgets/header_bar.dart';
import '../widgets/event_card.dart'; // 👈 use your EventCard

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';
  Map<String, dynamic> _filters = {};
  String? _sortOption;

  // 🧹 Helper to clean Firebase URLs (still used for debug print)
  String _cleanImageUrl(dynamic value) {
    if (value == null) return '';
    return value
        .toString()
        .replaceAll(RegExp(r'[\n\r\t]'), '') // remove line breaks/tabs
        .replaceAll(' ', '') // remove stray spaces
        .trim();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          HeaderBar(
            onMenuSelected: (value) {
              if (value == 'home') {
                Navigator.pushReplacementNamed(context, '/');
              } else if (value == 'create') {
                Navigator.pushNamed(context, '/create');
              }
            },
          ),

          // 🔍 Search bar
          SearchBarWidget(
            onChanged: (query) => setState(() => _searchQuery = query),
          ),

          // 🧩 Filter bar (City / Type / Size)
          FilterBar(
            onFilterChanged: (filters) => setState(() => _filters = filters),
          ),

          // ⏱️ Sort bar (Date / Price)
          SortBar(
            selectedSort: _sortOption,
            onSortChanged: (sort) => setState(() => _sortOption = sort),
          ),

          const SizedBox(height: 8),

          // 🔥 Event list
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('events')
                  .orderBy('date')
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Center(child: Text('Error loading events'));
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text('No events found'));
                }

                final now = DateTime.now();
                final docs = snapshot.data!.docs.where((doc) {
                  final data = doc.data() as Map<String, dynamic>;
                  final dateString = data['date']?.toString() ?? '';
                  DateTime? eventDate;

                  try {
                    eventDate = DateTime.parse(dateString);
                  } catch (_) {}

                  // 🕒 Show only future events
                  if (eventDate == null || eventDate.isBefore(now)) {
                    return false;
                  }

                  final name = (data['name'] ?? '').toString().toLowerCase();
                  final city = (data['city'] ?? '').toString().toLowerCase();
                  final type = (data['type'] ?? '').toString().toLowerCase();
                  final size = (data['size'] ?? '').toString().toLowerCase();

                  final queryLower = _searchQuery.toLowerCase();

                  final matchesSearch = _searchQuery.isEmpty ||
                      name.contains(queryLower) ||
                      city.contains(queryLower) ||
                      type.contains(queryLower);

                  final matchesCity = _filters['city'] == null ||
                      city == _filters['city'].toString().toLowerCase();
                  final matchesType = _filters['type'] == null ||
                      type == _filters['type'].toString().toLowerCase();
                  final matchesSize = _filters['size'] == null ||
                      size.contains(_filters['size'].toString().toLowerCase());

                  return matchesSearch &&
                      matchesCity &&
                      matchesType &&
                      matchesSize;
                }).toList();

                // 🧠 Sort events
                if (_sortOption == 'date_asc') {
                  docs.sort((a, b) {
                    final da =
                        DateTime.tryParse((a['date'] ?? '').toString()) ??
                            DateTime(2100);
                    final db =
                        DateTime.tryParse((b['date'] ?? '').toString()) ??
                            DateTime(2100);
                    return da.compareTo(db);
                  });
                } else if (_sortOption == 'date_desc') {
                  docs.sort((a, b) {
                    final da =
                        DateTime.tryParse((a['date'] ?? '').toString()) ??
                            DateTime(2100);
                    final db =
                        DateTime.tryParse((b['date'] ?? '').toString()) ??
                            DateTime(2100);
                    return db.compareTo(da);
                  });
                } else if (_sortOption == 'price_asc') {
                  docs.sort((a, b) {
                    final pa =
                        double.tryParse((a['price'] ?? 0).toString()) ?? 0;
                    final pb =
                        double.tryParse((b['price'] ?? 0).toString()) ?? 0;
                    return pa.compareTo(pb);
                  });
                } else if (_sortOption == 'price_desc') {
                  docs.sort((a, b) {
                    final pa =
                        double.tryParse((a['price'] ?? 0).toString()) ?? 0;
                    final pb =
                        double.tryParse((b['price'] ?? 0).toString()) ?? 0;
                    return pb.compareTo(pa);
                  });
                }

                if (docs.isEmpty) {
                  return const Center(
                      child: Text('No matching future events'));
                }

                // 🪄 Display events using EventCard
                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;

                    // keep your debug log for image URL
                    String? rawImage;
                    if (data['images'] != null &&
                        data['images'] is List &&
                        (data['images'] as List).isNotEmpty) {
                      rawImage = (data['images'] as List).first.toString();
                    } else if (data['image'] != null) {
                      rawImage = data['image'].toString();
                    }
                    final cleanedUrl = _cleanImageUrl(rawImage);
                    print('Event "${data['name']}" image -> $cleanedUrl');

                    return EventCard(
                      data: data,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                EventDetailsScreen(event: data),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(dynamic dateString) {
    try {
      final parsed = DateTime.parse(dateString.toString());
      return DateFormat('MMM d, yyyy').format(parsed);
    } catch (_) {
      return dateString.toString();
    }
  }
}
