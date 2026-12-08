import 'package:flutter/material.dart';

void main() {
  runApp(const TicketSystemApp());
}

/// Root widget for the Ticket System Android application.
class TicketSystemApp extends StatelessWidget {
  const TicketSystemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ticket System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

/// Placeholder home screen ready for event list UI.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upcoming Events')),
      body: const Center(
        child: Text('Ready to build UI'),
      ),
    );
  }
}
