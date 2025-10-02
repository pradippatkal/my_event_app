import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_event_app/widgets/app_bar.dart';
import 'package:provider/provider.dart';

import '../models/event_model.dart';
import '../providers/event_provider.dart';
import '../widgets/custom_button.dart';
import 'location_picker_screen.dart';

class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _CreateEventScreenState createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _dateController = TextEditingController();
  final _locationController = TextEditingController();
  final _priceController = TextEditingController();

  File? _pickedImage;
  double? _latitude;
  double? _longitude;
  String _selectedCategory = 'Music';

  final List<String> _categories = ['Music', 'Tech', 'Art', 'Business', 'Sports'];

  void _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _pickedImage = File(pickedFile.path);
      });
    }
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      _dateController.text = picked.toIso8601String().split('T').first;
    }
  }

  void _getLocationFromMap() async {
    final LatLng? selected = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => LocationPickerScreen()),
    );

    if (selected != null) {
      setState(() {
        _latitude = selected.latitude;
        _longitude = selected.longitude;
        _locationController.text =
            'Lat: ${_latitude!.toStringAsFixed(4)}, Long: ${_longitude!.toStringAsFixed(4)}';
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate() && _pickedImage != null && _latitude != null) {
      final newEvent = EventModel(
        id: DateTime.now().toIso8601String(),
        title: _titleController.text,
        description: _descController.text,
        date: _dateController.text,
        location: _locationController.text,
        price: double.parse(_priceController.text),
        latitude: _latitude!,
        longitude: _longitude!,
        imagePath: _pickedImage!.path,
        capacity: 100,
      );

      Provider.of<EventProvider>(context, listen: false).addEvent(newEvent);
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please complete all fields including image and location")),
      );
    }
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      filled: true,
      fillColor: Colors.grey[100],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(label: 'Create New Event'),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: _pickedImage == null
                    ? Container(
                        height: 150,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.add_a_photo, size: 50),
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          _pickedImage!,
                          height: 150,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                decoration: _inputDecoration('Event Title', Icons.title),
                validator: (val) => val!.isEmpty ? 'Required' : null,
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: _inputDecoration('Description', Icons.description),
                validator: (val) => val!.isEmpty ? 'Required' : null,
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _dateController,
                readOnly: true,
                onTap: _pickDate,
                decoration: _inputDecoration('Date', Icons.calendar_today),
                validator: (val) => val!.isEmpty ? 'Required' : null,
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _locationController,
                readOnly: true,
                onTap: _getLocationFromMap,
                decoration: _inputDecoration('Location', Icons.location_on),
                validator: (val) => val!.isEmpty ? 'Required' : null,
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: _inputDecoration('Price', Icons.attach_money),
                validator: (val) => val!.isEmpty ? 'Required' : null,
              ),
              SizedBox(height: 12),
              DropdownButtonFormField(
                decoration: _inputDecoration('Category', Icons.category),
                value: _selectedCategory,
                items: _categories.map((cat) {
                  return DropdownMenuItem(value: cat, child: Text(cat));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value!;
                  });
                },
              ),
              SizedBox(height: 20),
              CustomButton(label: 'Create Event', onPressed: _submitForm),
            ],
          ),
        ),
      ),
    );
  }
}
