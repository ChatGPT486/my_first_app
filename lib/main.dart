// EXERCISE 6: replace lib/main.dart with this (keeps ProfileCard, adds a list).
// Replace the three items with your own.
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My First App',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Your three own items: (name, role)
  final List<(String, String)> people = const [
    ('Item one', 'Description one'),
    ('Item two', 'Description two'),
    ('Item three', 'Description three'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My items')),
      body: ListView.builder(
        itemCount: people.length,
        itemBuilder: (context, i) =>
            ProfileCard(name: people[i].$1, role: people[i].$2),
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.name, required this.role});

  final String name;
  final String role;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(radius: 28, child: Text(name[0])),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: Theme.of(context).textTheme.titleMedium),
                  Text(role),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
