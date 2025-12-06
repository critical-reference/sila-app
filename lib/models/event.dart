import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  final String id;
  final String name;
  final String city;
  final String location;
  final String date;
  final String time;
  final double price;
  final String type;
  final bool ladiesOnly;
  final bool isPrivate;
  final String size;
  final String venueType;
  final String organizer;
  final String contact;
  final String description;
  final String image;
  final bool isFeatured;
  final String level;
  final String registrationLink;
  final List<String> sponsors;
  final List<String> tags;
  final String? uid; // optional, creator/user ID
  final Timestamp? createdAt;

  Event({
    required this.id,
    required this.name,
    required this.city,
    required this.location,
    required this.date,
    required this.time,
    required this.price,
    required this.type,
    required this.ladiesOnly,
    required this.isPrivate,
    required this.size,
    required this.venueType,
    required this.organizer,
    required this.contact,
    required this.description,
    required this.image,
    required this.isFeatured,
    required this.level,
    required this.registrationLink,
    required this.sponsors,
    required this.tags,
    this.uid,
    this.createdAt,
  });

  /// 🧩 Convert Firestore Document to Event object
  factory Event.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};

    return Event(
      id: doc.id,
      name: data['name'] ?? '',
      city: data['city'] ?? '',
      location: data['location'] ?? '',
      date: data['date'] ?? '',
      time: data['time'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      type: data['type'] ?? '',
      ladiesOnly: data['ladiesOnly'] ?? false,
      isPrivate: data['isPrivate'] ?? false,
      size: data['size'] ?? '',
      venueType: data['venueType'] ?? '',
      organizer: data['organizer'] ?? '',
      contact: data['contact'] ?? '',
      description: data['description'] ?? '',
      image: data['image'] ?? '',
      isFeatured: data['isFeatured'] ?? false,
      level: data['level'] ?? '',
      registrationLink: data['registrationLink'] ?? '',
      sponsors: List<String>.from(data['sponsors'] ?? []),
      tags: List<String>.from(data['tags'] ?? []),
      uid: data['uid'],
      createdAt: data['createdAt'],
    );
  }

  /// 📝 Convert Event object to Firestore map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'city': city,
      'location': location,
      'date': date,
      'time': time,
      'price': price,
      'type': type,
      'ladiesOnly': ladiesOnly,
      'isPrivate': isPrivate,
      'size': size,
      'venueType': venueType,
      'organizer': organizer,
      'contact': contact,
      'description': description,
      'image': image,
      'isFeatured': isFeatured,
      'level': level,
      'registrationLink': registrationLink,
      'sponsors': sponsors,
      'tags': tags,
      'uid': uid,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
    };
  }

  factory Event.fromMap(String id, Map<String, dynamic> data) {
    return Event(
      id: id,
      name: data['name'] ?? '',
      city: data['city'] ?? '',
      location: data['location'] ?? '',
      date: data['date'] ?? '',
      time: data['time'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      type: data['type'] ?? '',
      ladiesOnly: data['ladiesOnly'] ?? false,
      isPrivate: data['isPrivate'] ?? false,
      size: data['size'] ?? '',
      venueType: data['venueType'] ?? '',
      organizer: data['organizer'] ?? '',
      contact: data['contact'] ?? '',
      description: data['description'] ?? '',
      image: data['image'] ?? '',
      isFeatured: data['isFeatured'] ?? false,
      level: data['level'] ?? '',
      registrationLink: data['registrationLink'] ?? '',
      sponsors: List<String>.from(data['sponsors'] ?? []),
      tags: List<String>.from(data['tags'] ?? []),
      uid: data['uid'],
      createdAt: data['createdAt'],
    );
  }
}
