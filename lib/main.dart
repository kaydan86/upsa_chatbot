import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  // Ensure Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Firebase
  await Firebase.initializeApp();
  runApp(const UPSAChatbotApp());
}

class UPSAChatbotApp extends StatelessWidget {
  const UPSAChatbotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UPSA Chatbot',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('UPSA Chatbot'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: ElevatedButton(
            onPressed: () async {
              // Create a test message
              final testMessage = {
                'text': 'Hello from the UPSA Chatbot!',
                'timestamp': Timestamp.now(),
              };

              // Add it to Firestore
              await FirebaseFirestore.instance
                  .collection('test_messages')
                  .add(testMessage);

              // Show a confirmation (optional)
              print('Test message sent to Firestore!');
            },
            child: const Text('Test Firebase Connection'),
          ),
        ),
      ),
    );
  }
}
