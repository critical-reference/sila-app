import 'package:flutter/material.dart';

class EventDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> event;

  const EventDetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(event['name'] ?? 'Event Details'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼 Image
            if (event['image'] != null && event['image'].toString().isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  event['image'],
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder: (context, _, __) => Container(
                    height: 220,
                    color: Colors.grey[300],
                    child: const Icon(Icons.fitness_center, size: 60),
                  ),
                ),
              ),
            const SizedBox(height: 20),

            // 🏷 Title
            Text(
              event['name'] ?? '',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            // 📍 Location & Date
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 18,
                  color: Colors.blueGrey,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    event['location'] ?? '',
                    style: textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 18,
                  color: Colors.blueGrey,
                ),
                const SizedBox(width: 4),
                Text(
                  '${event['date']} • ${event['time'] ?? ''}',
                  style: textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 🧘 Event Type & Level
            Row(
              children: [
                _buildTagChip(event['type']),
                const SizedBox(width: 8),
                if (event['level'] != null &&
                    event['level'].toString().isNotEmpty)
                  _buildTagChip(event['level']),
                if (event['ladiesOnly'] == true)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: _buildTagChip(
                      'Ladies Only',
                      color: Colors.pinkAccent,
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 20),

            // 💬 Description
            Text(
              'About',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              event['description'] ?? '',
              style: textTheme.bodyLarge?.copyWith(height: 1.4),
            ),

            const SizedBox(height: 20),

            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('💰 Price: ${event['price'] ?? 'Free'} AED'),
                const SizedBox(height: 8),
                Text('👥 Size: ${event['size'] ?? 'N/A'}'),
                const SizedBox(height: 8),
                Text('🏠 Venue type: ${event['venueType'] ?? 'Unspecified'}'),
                const SizedBox(height: 8),
                Text('🧑‍💼 Organizer: ${event['organizer'] ?? 'Unknown'}'),
              ],
            ),
            const SizedBox(height: 20),

            // 🌐 Registration link
            if (event['registrationLink'] != null &&
                event['registrationLink'].toString().isNotEmpty)
              ElevatedButton.icon(
                onPressed: () {
                  // TODO: open URL with url_launcher
                },
                icon: const Icon(Icons.open_in_new),
                label: const Text('Register Now'),
              ),

            // 📞 Contact info
            if (event['contact'] != null &&
                event['contact'].toString().isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text('📞 Contact: ${event['contact']}'),
              ),

            const SizedBox(height: 24),

            // 🏅 Sponsors
            if (event['sponsors'] != null &&
                (event['sponsors'] as List).isNotEmpty) ...[
              Text(
                'Sponsors',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: (event['sponsors'] as List)
                    .map((s) => Chip(label: Text(s.toString())))
                    .toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTagChip(String? text, {Color color = Colors.blueAccent}) {
    if (text == null || text.isEmpty) return const SizedBox.shrink();
    return Chip(
      label: Text(text),
      backgroundColor: color.withOpacity(0.15),
      labelStyle: TextStyle(color: color, fontWeight: FontWeight.w500),
    );
  }
}
