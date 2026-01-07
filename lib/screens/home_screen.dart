import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Notice Board', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 15),
        _buildNotice('Tournament Live', 'All matches for January are now scheduled.', '04 Jan 2026'),
        _buildNotice('Match Timings', 'Please check the calendar for morning and afternoon slots.', '04 Jan 2026'),
      ],
    );
  }

  Widget _buildNotice(String title, String subtitle, String date) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.campaign, color: Colors.green),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: Text(date, style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ),
    );
  }
}