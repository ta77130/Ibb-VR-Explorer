import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ibb VR Explorer',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  final places = const [
    {'name': 'Jibla - Queen Arwa Mosque', 'desc': 'Historic city and mosque of Queen Arwa'},
    {'name': 'Old City of Ibb', 'desc': 'Old stone houses and markets'},
    {'name': 'Mashwara Park', 'desc': 'Green park with view of Ibb'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ibb VR Explorer - Demo')),
      body: ListView.builder(
        itemCount: places.length,
        itemBuilder: (context, i) {
          return Card(
            margin: const EdgeInsets.all(12),
            child: ListTile(
              title: Text(places[i]['name']!),
              subtitle: Text(places[i]['desc']!),
              leading: const Icon(Icons.place, color: Colors.teal),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('VR Tour: ${places[i]['name']} - Full VR on PICO')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
