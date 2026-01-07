import 'package:flutter/material.dart';

class TeamsScreen extends StatelessWidget {
  const TeamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> depts = [
      'Computer Science & Engineering',
      'Electrical & Electronic Engineering',
      'Civil Engineering',
      'Business Administration',
      'Architecture',
      'Law',
      'English',
      'Islamic Studies',
      'Public Health',
      'Tourism & Hospitality',
      'Bangla'
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: depts.length,
      itemBuilder: (context, index) => Card(
        elevation: 2,
        margin: const EdgeInsets.only(bottom: 10),
        child: ListTile(
          leading: const CircleAvatar(
            backgroundColor: Color(0xFF1B5E20),
            child: Icon(Icons.business, color: Colors.white),
          ),
          title: Text(depts[index], style: const TextStyle(fontWeight: FontWeight.bold)),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DepartmentTeamsDetail(deptName: depts[index]),
              ),
            );
          },
        ),
      ),
    );
  }
}

class DepartmentTeamsDetail extends StatelessWidget {
  final String deptName;
  const DepartmentTeamsDetail({super.key, required this.deptName});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(deptName, style: const TextStyle(fontSize: 16)),
          backgroundColor: Colors.green.shade700,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.sports_cricket), text: "Cricket"),
              Tab(icon: Icon(Icons.sports_soccer), text: "Football"),
            ],
            indicatorColor: Colors.white,
            labelColor: Colors.white,
          ),
        ),
        body: TabBarView(
          children: [
            _buildPlayerList("Cricket"),
            _buildPlayerList("Football"),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayerList(String sport) {
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: 15,
      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.green.shade100,
              child: Text('${index + 1}', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
            ),
            title: Text('Player Name ${index + 1}'),
            subtitle: Text('$deptName - $sport Squad'),
            trailing: const Icon(Icons.person, color: Colors.blueGrey),
          ),
        );
      },
    );
  }
}