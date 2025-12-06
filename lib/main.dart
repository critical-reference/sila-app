import 'package:fit_events_app/models/event.dart';
import 'package:fit_events_app/screens/create_event_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'screens/home_screen.dart';
import 'firebase_options.dart';
import 'package:google_fonts/google_fonts.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //await seedEvents();
  //await seedExtraEvents();
  runApp(const FitEventsApp());
}

Future<void> seedExtraEvents() async {
  final firestore = FirebaseFirestore.instance;

  final newEvents = [
    {
      "name": "Desert Burn Functional Throwdown",
      "city": "Dubai",
      "location": "Dubai Hills Mall Arena",
      "type": "Functional",
      "ladiesOnly": false,
      "isPrivate": false,
      "price": 120,
      "date": "2025-11-28",
      "time": "08:00 AM",
      "level": "Intermediate",
      "size": "medium",
      "venueType": "Indoor",
      "organizer": "UAE Functional Fitness Federation",
      "description":
          "A high-intensity team competition featuring endurance, agility, and strength tests.",
      "contact": "info@uaefff.ae",
      "registrationLink": "https://uaefff.ae/signup",
      "sponsors": ["Reebok", "NOCCO", "WIT Fitness"],
      "tags": ["crossfit", "team", "indoor"],
      "uid": "admin123",
      "image": "https://example.com/desertburn.jpg",
      "isFeatured": true,
    },
    {
      "name": "Sunset Beach Yoga Flow",
      "city": "Abu Dhabi",
      "location": "Saadiyat Public Beach",
      "type": "Yoga",
      "ladiesOnly": false,
      "isPrivate": false,
      "price": 0,
      "date": "2025-12-02",
      "time": "05:30 PM",
      "level": "Beginner-friendly",
      "size": "large",
      "venueType": "Outdoor",
      "organizer": "YogaOne Abu Dhabi",
      "description":
          "A serene sunset yoga session by the beach. Bring your mat and positive energy.",
      "contact": "hello@yogaone.ae",
      "registrationLink": "https://yogaone.ae/events/sunset",
      "sponsors": ["Lululemon", "Evian"],
      "tags": ["yoga", "outdoor", "free", "sunset"],
      "uid": "yoga123",
      "image": "https://example.com/sunsetyoga.jpg",
      "isFeatured": true,
    },
    {
      "name": "Ras Al Khaimah Desert Ride",
      "city": "Ras Al Khaimah",
      "location": "RAK Desert Trail Loop",
      "type": "Cycling",
      "ladiesOnly": false,
      "isPrivate": false,
      "price": 50,
      "date": "2025-12-08",
      "time": "06:00 AM",
      "level": "Advanced",
      "size": "large",
      "venueType": "Outdoor",
      "organizer": "RAK Cycling Club",
      "description":
          "A scenic 60 km endurance ride through the dunes and mountain roads of RAK.",
      "contact": "ride@rakcycling.ae",
      "registrationLink": "https://rakcycling.ae/desertride",
      "sponsors": ["Specialized", "Garmin", "Red Bull"],
      "tags": ["cycling", "endurance", "outdoor"],
      "uid": "cycle456",
      "image": "https://example.com/rakride.jpg",
      "isFeatured": true,
    },
    {
      "name": "Ladies Only Dance Fitness Jam",
      "city": "Sharjah",
      "location": "Al Majaz Amphitheatre Studio",
      "type": "Dance Fitness",
      "ladiesOnly": true,
      "isPrivate": false,
      "price": 80,
      "date": "2025-11-25",
      "time": "07:00 PM",
      "level": "All levels",
      "size": "medium",
      "venueType": "Indoor",
      "organizer": "Sharjah Women’s Fitness Hub",
      "description":
          "A vibrant, high-energy dance workout designed exclusively for women to move, sweat, and have fun.",
      "contact": "events@swfh.ae",
      "registrationLink": "https://swfh.ae/register",
      "sponsors": ["Adidas Women", "Fitbit"],
      "tags": ["dance", "women", "indoor"],
      "uid": "coach789",
      "image": "https://example.com/dancejam.jpg",
      "isFeatured": false,
    },
    {
      "name": "Recovery & Mobility Workshop",
      "city": "Dubai",
      "location": "Alserkal Avenue Studio 3",
      "type": "Recovery",
      "ladiesOnly": false,
      "isPrivate": true,
      "price": 100,
      "date": "2025-12-12",
      "time": "03:00 PM",
      "level": "All levels",
      "size": "small",
      "venueType": "Indoor",
      "organizer": "FitGround",
      "description":
          "Hands-on mobility, stretching, and cold therapy class designed to improve performance and reduce soreness.",
      "contact": "info@fitground.ae",
      "registrationLink": "https://fitground.ae/mobility",
      "sponsors": ["Therabody", "Hyperice"],
      "tags": ["mobility", "recovery", "workshop"],
      "uid": "fitground001",
      "image": "https://example.com/recovery.jpg",
      "isFeatured": true,
    },
  ];

  for (var event in newEvents) {
    await firestore.collection('events').add(event);
  }

  print("✅ Successfully seeded 5 new events!");
}

Future<void> seedEvents() async {
  final firestore = FirebaseFirestore.instance;

  final events = [
    Event(
      id: '',
      name: 'Sunset Beach Yoga',
      city: 'Dubai',
      location: 'Jumeirah Beach',
      date: '2025-11-15',
      time: '7:00 AM',
      price: 50,
      type: 'yoga',
      ladiesOnly: true,
      isPrivate: false,
      size: 'small',
      venueType: 'outdoor',
      organizer: 'FitGirls DXB',
      contact: '@fitgirlsdxb',
      description:
          'Join us for a relaxing yoga session on the beach during sunset.',
      image: 'https://example.com/yoga.jpg',
      isFeatured: true,
      level: 'Beginner-friendly',
      registrationLink: 'https://fitlink.com/yoga',
      sponsors: ['Nike', 'MyProtein'],
      tags: ['yoga', 'outdoor', 'free'],
      uid: null,
      createdAt: null,
    ),
    Event(
      id: '',
      name: 'Al Qudra Cycling Challenge',
      city: 'Dubai',
      location: 'Al Qudra Loop',
      date: '2025-11-20',
      time: '6:00 AM',
      price: 0,
      type: 'cycling',
      ladiesOnly: false,
      isPrivate: false,
      size: 'large',
      venueType: 'outdoor',
      organizer: 'Dubai Cyclists Club',
      contact: '@dubaicyclists',
      description:
          'A scenic endurance ride through the desert loop — open to all riders.',
      image: 'https://example.com/cycle.jpg',
      isFeatured: true,
      level: 'Intermediate',
      registrationLink: 'https://fitlink.com/cycling',
      sponsors: ['Garmin', 'PowerBar'],
      tags: ['cycling', 'outdoor', 'endurance'],
      uid: null,
      createdAt: null,
    ),
    // 🧘 Add more sample events here
  ];

  for (var event in events) {
    await firestore.collection('events').add(event.toMap());
  }

  print("✅ Events successfully seeded to Firestore!");
}

class FitEventsApp extends StatelessWidget {
  const FitEventsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'S I L A',
      theme: ThemeData(
        textTheme: GoogleFonts.ralewayTextTheme(), // 👈 sets Raleway globally
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFC16862)),
        useMaterial3: true,
      ),
      home: HomeScreen(),
      routes: {
        '/create': (context) => const CreateEventScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
