import 'dart:typed_data';
import 'dart:io' show File;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firestore = FirebaseFirestore.instance;
  final _storage = FirebaseStorage.instance;
  final _picker = ImagePicker();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _organizerController = TextEditingController();

  bool _ladiesOnly = false;
  bool _isPrivate = false;
  String _type = 'Functional';
  String _venueType = 'Indoor';
  String _size = 'Small (<20)';
  String _level = 'Beginner';

  List<String> _sponsors = [];
  final TextEditingController _sponsorInputController = TextEditingController();

  // ✅ Fixed image handling for Web + Mobile
  final List<XFile> _pickedImages = [];
  final List<Uint8List> _webImageBytes = [];
  final List<String> _uploadedImageUrls = [];

  // ────────────────────────────────────────────────
  Future<void> _pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      _dateController.text = DateFormat('yyyy-MM-dd').format(pickedDate);
    }
  }

  Future<void> _pickTime() async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {
      _timeController.text = pickedTime.format(context);
    }
  }

  // ────────────────────────────────────────────────
  Future<void> _pickImages() async {
    final picked = await _picker.pickMultiImage(imageQuality: 80);
    if (picked.isEmpty) return;

    final canAdd = 3 - _pickedImages.length;
    final toAdd = picked.take(canAdd);

    for (final x in toAdd) {
      _pickedImages.add(x);
      if (kIsWeb) _webImageBytes.add(await x.readAsBytes());
    }

    setState(() {});
  }

  Future<void> _uploadImages() async {
    _uploadedImageUrls.clear();

    for (int i = 0; i < _pickedImages.length; i++) {
      final x = _pickedImages[i];
      final ext = x.name.split('.').last.toLowerCase();
      final fileName =
          'events/${DateTime.now().millisecondsSinceEpoch}_${x.name}';
      final ref = _storage.ref().child(fileName);

      if (kIsWeb) {
        final bytes = _webImageBytes[i];
        final meta = SettableMetadata(contentType: 'image/$ext');
        final task = await ref.putData(bytes, meta);
        final url = await task.ref.getDownloadURL();
        _uploadedImageUrls.add(url);
      } else {
        final file = File(x.path);
        final task =
            await ref.putFile(file, SettableMetadata(contentType: 'image/$ext'));
        final url = await task.ref.getDownloadURL();
        _uploadedImageUrls.add(url);
      }
    }
  }

  // ────────────────────────────────────────────────
  Future<void> _submitEvent() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      await _uploadImages();

      await _firestore.collection('events').add({
        'name': _nameController.text.trim(),
        'city': _cityController.text.trim(),
        'location': _locationController.text.trim(),
        'date': _dateController.text.trim(),
        'time': _timeController.text.trim(),
        'type': _type,
        'venueType': _venueType,
        'size': _size,
        'level': _level,
        'ladiesOnly': _ladiesOnly,
        'isPrivate': _isPrivate,
        'price': double.tryParse(_priceController.text.trim()) ?? 0,
        'description': _descriptionController.text.trim(),
        'contact': _contactController.text.trim(),
        'organizer': _organizerController.text.trim(),
        'sponsors': _sponsors,
        'images': _uploadedImageUrls,
        'approved': false,
        'createdAt': FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✅ Event submitted for approval')),
      );

      _formKey.currentState!.reset();
      setState(() {
        _pickedImages.clear();
        _webImageBytes.clear();
        _uploadedImageUrls.clear();
        _sponsors.clear();
        _ladiesOnly = false;
        _isPrivate = false;
      });
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  void _addSponsor() {
    final sponsor = _sponsorInputController.text.trim();
    if (sponsor.isNotEmpty && !_sponsors.contains(sponsor)) {
      setState(() {
        _sponsors.add(sponsor);
        _sponsorInputController.clear();
      });
    }
  }

  // ────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Event'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField('Event Name', _nameController),
              _buildTextField('City', _cityController),
              _buildTextField('Location', _locationController),

              GestureDetector(
                onTap: _pickDate,
                child: AbsorbPointer(child: _buildTextField('Date', _dateController)),
              ),
              GestureDetector(
                onTap: _pickTime,
                child: AbsorbPointer(child: _buildTextField('Time', _timeController)),
              ),

              DropdownButtonFormField<String>(
                value: _type,
                decoration: const InputDecoration(labelText: 'Event Type'),
                items: const [
                  DropdownMenuItem(value: 'Functional', child: Text('Functional')),
                  DropdownMenuItem(value: 'Running', child: Text('Running')),
                  DropdownMenuItem(value: 'Yoga', child: Text('Yoga')),
                  DropdownMenuItem(value: 'Recovery', child: Text('Recovery')),
                  DropdownMenuItem(value: 'Cycling', child: Text('Cycling')),
                  DropdownMenuItem(value: 'CrossFit', child: Text('CrossFit')),
                ],
                onChanged: (v) => setState(() => _type = v!),
              ),

              DropdownButtonFormField<String>(
                value: _venueType,
                decoration: const InputDecoration(labelText: 'Venue Type'),
                items: const [
                  DropdownMenuItem(value: 'Indoor', child: Text('Indoor')),
                  DropdownMenuItem(value: 'Outdoor', child: Text('Outdoor')),
                  DropdownMenuItem(value: 'Beach', child: Text('Beach')),
                  DropdownMenuItem(value: 'Gym', child: Text('Gym')),
                ],
                onChanged: (v) => setState(() => _venueType = v!),
              ),

              _buildTextField('Price (AED)', _priceController,
                  keyboardType: TextInputType.number),
              _buildTextField('Description', _descriptionController, maxLines: 3),
              _buildTextField('Contact Info', _contactController),
              _buildTextField('Organizer', _organizerController),

              CheckboxListTile(
                title: const Text('Ladies Only'),
                value: _ladiesOnly,
                onChanged: (v) => setState(() => _ladiesOnly = v!),
              ),
              CheckboxListTile(
                title: const Text('Private Event'),
                value: _isPrivate,
                onChanged: (v) => setState(() => _isPrivate = v!),
              ),

              const Divider(),

              // 🏷 Sponsors
              const Text('Sponsors', style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _sponsorInputController,
                      decoration: const InputDecoration(hintText: 'Add sponsor name...'),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle, color: Color(0xFF2596BE)),
                    onPressed: _addSponsor,
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                children: _sponsors
                    .map((s) => Chip(
                          label: Text(s),
                          deleteIcon: const Icon(Icons.close),
                          onDeleted: () => setState(() => _sponsors.remove(s)),
                        ))
                    .toList(),
              ),

              const Divider(),

              // 📸 Image upload + preview
              const Text('Upload up to 3 images',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (int i = 0; i < _pickedImages.length; i++)
                    Stack(
                      alignment: Alignment.topRight,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: kIsWeb
                              ? Image.memory(_webImageBytes[i],
                                  width: 100, height: 100, fit: BoxFit.cover)
                              : Image.file(File(_pickedImages[i].path),
                                  width: 100, height: 100, fit: BoxFit.cover),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              _pickedImages.removeAt(i);
                              if (kIsWeb) _webImageBytes.removeAt(i);
                            });
                          },
                        ),
                      ],
                    ),
                  if (_pickedImages.length < 3)
                    GestureDetector(
                      onTap: _pickImages,
                      child: Container(
                        width: 100,
                        height: 100,
                        color: Colors.grey[300],
                        child: const Icon(Icons.add_a_photo,
                            color: Colors.black54),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: _submitEvent,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2596BE),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                  ),
                  child: const Text('Submit Event'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ────────────────────────────────────────────────
  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        maxLines: maxLines,
        keyboardType: keyboardType,
        validator: (value) => (value == null || value.trim().isEmpty)
            ? 'Please enter $label'
            : null,
      ),
    );
  }
}
