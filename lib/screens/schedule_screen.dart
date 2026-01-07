import 'package:flutter/material.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  final Map<int, Map<String, String>> tournamentData = {
    1: {'teams': 'CSE vs EEE (Football)', 'time': '10:00 AM'},
    2: {'teams': 'BBA vs Law (Cricket)', 'time': '02:00 PM'},
    3: {'teams': 'Civil vs English (Football)', 'time': '11:00 AM'},
    4: {'teams': 'Architecture vs PH (Cricket)', 'time': '03:30 PM'},
    5: {'teams': 'THM vs Bangla (Football)', 'time': '09:30 AM'},
    6: {'teams': 'Islamic vs CSE (Cricket)', 'time': '01:00 PM'},
    7: {'teams': 'EEE vs Civil (Football)', 'time': '10:30 AM'},
    8: {'teams': 'Law vs Architecture (Cricket)', 'time': '02:30 PM'},
    9: {'teams': 'English vs BBA (Football)', 'time': '11:30 AM'},
    10: {'teams': 'PH vs THM (Cricket)', 'time': '03:00 PM'},
    11: {'teams': 'Bangla vs Islamic (Football)', 'time': '10:00 AM'},
    12: {'teams': 'CSE vs Civil (Cricket)', 'time': '01:30 PM'},
    13: {'teams': 'EEE vs Law (Football)', 'time': '09:00 AM'},
    14: {'teams': 'BBA vs Architecture (Cricket)', 'time': '02:00 PM'},
    15: {'teams': 'English vs PH (Football)', 'time': '11:00 AM'},
    16: {'teams': 'THM vs Islamic (Cricket)', 'time': '03:30 PM'},
    17: {'teams': 'Bangla vs CSE (Football)', 'time': '10:30 AM'},
    18: {'teams': 'Civil vs Law (Cricket)', 'time': '01:00 PM'},
    19: {'teams': 'Architecture vs English (Football)', 'time': '09:30 AM'},
    20: {'teams': 'PH vs BBA (Cricket)', 'time': '02:30 PM'},
    21: {'teams': 'Islamic vs EEE (Football)', 'time': '11:30 AM'},
    22: {'teams': 'THM vs Civil (Cricket)', 'time': '03:00 PM'},
    23: {'teams': 'Bangla vs Law (Football)', 'time': '10:00 AM'},
    24: {'teams': 'CSE vs Architecture (Cricket)', 'time': '01:30 PM'},
    25: {'teams': 'EEE vs English (Football)', 'time': '09:00 AM'},
    26: {'teams': 'BBA vs THM (Cricket)', 'time': '02:00 PM'},
    27: {'teams': 'Civil vs Islamic (Football)', 'time': '11:00 AM'},
    28: {'teams': 'Architecture vs Bangla (Cricket)', 'time': '03:30 PM'},
    29: {'teams': 'PH vs CSE (Football)', 'time': '10:30 AM'},
    30: {'teams': 'Law vs EEE (Cricket)', 'time': '01:00 PM'},
    31: {'teams': 'GRAND FINALE (All Sports)', 'time': '10:00 AM - 06:00 PM'},
  };

  final List<String> weekDays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            width: double.infinity,
            color: Colors.green.shade50,
            child: Column(
              children: [
                const Text('Intra-University Tournament',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
                Text('January 2026',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: weekDays.map((day) =>
                  Text(day, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey))).toList(),
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: 31 + 4,
            itemBuilder: (context, index) {
              if (index < 4) return const SizedBox.shrink();
              int day = index - 3;
              return GestureDetector(
                onTap: () => _showMatchDetails(day),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.green.shade700,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(2, 2))],
                  ),
                  alignment: Alignment.center,
                  child: Text('$day',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              );
            },
          ),
          const Padding(
            padding: EdgeInsets.all(25.0),
            child: Text('Tap any date to view Match Time and Details.',
                style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic)),
          ),
        ],
      ),
    );
  }

  void _showMatchDetails(int day) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        height: 280,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tournament Match: Jan $day',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            const SizedBox(height: 10),
            _buildDetailRow(Icons.groups, tournamentData[day]!['teams']!),
            const SizedBox(height: 12),
            _buildDetailRow(Icons.access_time_filled, 'Match Time: ${tournamentData[day]!['time']}'),
            const SizedBox(height: 12),
            _buildDetailRow(Icons.location_on, 'Leading University Sports complex'),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.green, size: 28),
        const SizedBox(width: 12),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500))),
      ],
    );
  }
}