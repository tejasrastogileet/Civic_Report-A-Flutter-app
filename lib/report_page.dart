import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';

class ReportPage extends StatefulWidget {
  @override
  _ReportPageState createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _complaintController = TextEditingController();
  File? _selectedImage;
  String? _location;
  String? _complaintCategory;
  String? _imageLabel;

  final ImagePicker _picker = ImagePicker();

  late AnimationController _textAnimationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _textAnimationController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _fadeAnimation =
        CurvedAnimation(parent: _textAnimationController, curve: Curves.easeIn);
    _textAnimationController.forward();
  }

  @override
  void dispose() {
    _complaintController.dispose();
    _textAnimationController.dispose();
    super.dispose();
  }

  Future<void> _pickFromCamera() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
      _runImageLabeling();
    }
  }

  Future<void> _pickFromGallery() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
      _runImageLabeling();
    }
  }

  void _categorizeComplaint() {
    final text = _complaintController.text.toLowerCase();
    if (text.contains("garbage") || text.contains("trash")) {
      _complaintCategory = "Garbage";
    } else if (text.contains("road")) {
      _complaintCategory = "Road";
    } else if (text.contains("water")) {
      _complaintCategory = "Water";
    } else {
      _complaintCategory = "Other";
    }
  }

  void _runImageLabeling() {
    setState(() {
      _imageLabel = "Detected: Garbage (Dummy)";
    });
  }

  Future<void> _getLocation() async {
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    setState(() {
      _location = "${position.latitude}, ${position.longitude}";
    });
  }

  void _goToReportForm() {
    _categorizeComplaint();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AutomatedReportForm(
          name: "John Doe",
          email: "john@example.com",
          aadhaar: "1234-5678-9012",
          location: _location ?? "Not Captured",
          complaintCategory: _complaintCategory ?? "Unknown",
          imageLabel: _imageLabel ?? "Not Detected",
          complaintText: _complaintController.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/repo.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            color: Colors.black.withOpacity(0.6), // dark overlay for readability
          ),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  Image.asset("assets/logos.jpg", height: 120),
                  const SizedBox(height: 20),
                  const Text(
                    "Civic Synergy",
                    style: TextStyle(
                      fontSize: 32,
                      color: Colors.amber,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                            color: Colors.black87,
                            offset: Offset(2, 2),
                            blurRadius: 4)
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: const Text(
                      "Report your problem",
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.white70,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Form Card
                  Card(
                    color: Colors.white.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    elevation: 8,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          TextField(
                            controller: _complaintController,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15)),
                              labelText: "Write your complaint here",
                              labelStyle: const TextStyle(color: Colors.white70),
                            ),
                            maxLines: 3,
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton.icon(
                                onPressed: _pickFromCamera,
                                icon: const Icon(Icons.camera_alt),
                                label: const Text("Camera"),
                              ),
                              ElevatedButton.icon(
                                onPressed: _pickFromGallery,
                                icon: const Icon(Icons.upload),
                                label: const Text("Upload"),
                              ),
                            ],
                          ),
                          if (_selectedImage != null) ...[
                            const SizedBox(height: 10),
                            Image.file(_selectedImage!, height: 150),
                          ],
                          const SizedBox(height: 20),
                          ElevatedButton.icon(
                            onPressed: _getLocation,
                            icon: const Icon(Icons.location_on),
                            label: const Text("Get Location"),
                          ),
                          if (_location != null) Text("📍 $_location",
                              style: const TextStyle(color: Colors.white70)),
                          const SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: _goToReportForm,
                            child: const Text("Next"),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AutomatedReportForm extends StatelessWidget {
  final String name;
  final String email;
  final String aadhaar;
  final String location;
  final String complaintCategory;
  final String imageLabel;
  final String complaintText;

  AutomatedReportForm({
    required this.name,
    required this.email,
    required this.aadhaar,
    required this.location,
    required this.complaintCategory,
    required this.imageLabel,
    required this.complaintText,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Automated Report Form")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(" Name: $name"),
            Text(" Email: $email"),
            Text(" Aadhaar: $aadhaar"),
            Text("Location: $location"),
            Text("Complaint: $complaintText"),
            Text(" Category (AI): $complaintCategory"),
            Text(" Image Label (AI): $imageLabel"),
          ],
        ),
      ),
    );
  }
}
