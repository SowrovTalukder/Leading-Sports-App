import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Column(
        children: [
          const CircleAvatar(radius: 60, backgroundColor: Colors.green, child: Icon(Icons.person, size: 60, color: Colors.white)),
          const SizedBox(height: 20),
          Text(user?.email ?? 'Guest Mode', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Divider(height: 50, thickness: 1, indent: 20, endIndent: 20),
          const Text('Admin & Support', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          _buildSupportCard('Sowrov Talukder Rudro', 'Developer & Admin', Icons.admin_panel_settings),
          _buildSupportCard('sowrovtalukderrudro24@gmail.com', 'Contact Email', Icons.email),
          ElevatedButton(
              onPressed: () async {
                await Supabase.instance.client.auth.signOut();
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginScreen())
                );
              },
              child: const Text("Logout")
          ),
        ],
      ),
    );
  }

  Widget _buildSupportCard(String title, String subtitle, IconData icon) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: ListTile(leading: Icon(icon, color: Colors.green), title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(subtitle)),
    );
  }
}