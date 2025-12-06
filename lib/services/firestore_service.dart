import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/event.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Fetch all events
  Stream<List<Event>> getEvents() {
    return _db.collection('events')  // Firestore collection name
      .orderBy('date')              // optional: order by date
      .snapshots()
      .map((snapshot) => snapshot.docs
          .map((doc) => Event.fromMap(doc.id, doc.data()))
          .toList());
  }

  // Optional: Fetch only featured events
  Stream<List<Event>> getFeaturedEvents() {
    return _db.collection('events')
      .where('isFeatured', isEqualTo: true)
      .snapshots()
      .map((snapshot) => snapshot.docs
          .map((doc) => Event.fromMap(doc.id, doc.data()))
          .toList());
  }
}
