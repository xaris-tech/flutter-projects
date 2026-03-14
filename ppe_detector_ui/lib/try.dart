import 'package:flutter/material.dart';

void main() {
  runApp(const PpeApp());
}

class PpeApp extends StatelessWidget {
  const PpeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal, // Medical color theme
        useMaterial3: true,
      ),
      home: const PpeHomeScreen(),
    );
  }
}

class PpeHomeScreen extends StatefulWidget {
  const PpeHomeScreen({super.key});

  @override
  State<PpeHomeScreen> createState() => _PpeHomeScreenState();
}

class _PpeHomeScreenState extends State<PpeHomeScreen> {

  double boxTop = 150;   // The Y position
  double boxLeft = 50;   // The X position
  Color boxColor = Colors.red; // The status color

  void simulateDetection() {
    setState(() {
      // We are "faking" what the AI will eventually do
      boxTop = 250; 
      boxLeft = 100;
      boxColor = Colors.green; // Simulate a safe mask found!
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PPE Scanner'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      // The Stack allows us to layer widgets on top of each other
      body: Stack(
        children: [
          // LAYER 1: The Camera Feed Placeholder
          Positioned.fill(
            child: Container(
              color: Colors.black87,
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.camera_alt, color: Colors.grey, size: 60),
                    SizedBox(height: 10),
                    Text("Camera Feed Will Go Here", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
          ),

          // LAYER 2: The Detection Overlay (Simulated Box)
          // In the future, your AI logic will control this position
          Positioned(
            top: boxTop,
            left: boxLeft,
            right: 50,
            height: 300,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.red, width: 3), // Red = No PPE?
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "NO MASK DETECTED", 
                    style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, backgroundColor: Colors.white),
                  ),
                ),
              ),
            ),
          ),

          // LAYER 3: Bottom Control Panel
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black26)],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const Text("Status: Scanning...", style: TextStyle(fontSize: 16)),
                  ElevatedButton(
                    onPressed: () {
                      // Logic to start scan
                    },
                    child: const Text("Start"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}