import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Retrieve the arguments passed to this page
    final Map<String, String> args = ModalRoute.of(context)!.settings.arguments as Map<String, String>;

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Name: ${args['name']}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('Email: ${args['email']}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('Password: ${args['password']}', style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
