import 'package:flutter/material.dart';

class EventCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback onTap;

  const EventCard({
    super.key,
    required this.data,
    required this.onTap,
  });

  String _cleanImageUrl(dynamic value) {
    if (value == null) return '';
    return value.toString().replaceAll(RegExp(r'[\n\r\t ]'), '').trim();
  }

  @override
  Widget build(BuildContext context) {
    // Pick image
    String rawUrl = '';
    if (data['images'] != null &&
        data['images'] is List &&
        (data['images'] as List).isNotEmpty) {
      rawUrl = data['images'][0].toString();
    } else if (data['image'] != null) {
      rawUrl = data['image'].toString();
    }

    final imageUrl = _cleanImageUrl(rawUrl);
    final city = data['city'] ?? '';
    final type = data['type'] ?? '';
    final price = (double.tryParse((data['price'] ?? 0).toString()) ?? 0) == 0
        ? 'Free'
        : 'AED ${data['price']}';
    final dateText = data['date']?.toString() ?? '';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        margin: const EdgeInsets.all(10),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // fixed-size image
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: imageUrl.isNotEmpty
                    ? Image.network(
                        imageUrl,
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        width: 70,
                        height: 70,
                        color: Colors.grey[300],
                        child: const Icon(Icons.fitness_center),
                      ),
              ),

              const SizedBox(width: 12),

              // text takes remaining width
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      data['name'] ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$city • $type',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$dateText • $price',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
