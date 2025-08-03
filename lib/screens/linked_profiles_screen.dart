import 'package:flutter/material.dart';
import 'firasa_personality_screen.dart';

class LinkedProfilesScreen extends StatelessWidget {
  const LinkedProfilesScreen({super.key});

  Widget _buildProfileCard(String name, String age, String relation, String imgUrl, double readiness, int matches) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(backgroundImage: NetworkImage(imgUrl), radius: 24),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("$name  •  Active", style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text("$age • $relation"),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text("Recent Activity", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text("• Received a new match request\n• Sent a message 1 day ago"),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(children: [
                  Text("${readiness.toInt()}%", style: const TextStyle(fontWeight: FontWeight.bold)),
                  const Text("Marriage Readiness")
                ]),
                Column(children: [
                  Text("$matches", style: const TextStyle(fontWeight: FontWeight.bold)),
                  const Text("Active Matches")
                ]),
                TextButton(onPressed: () {}, child: const Text("View All"))
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildToggle(String title, bool value) {
    return SwitchListTile(
      title: Text(title),
      value: value,
      onChanged: (v) {},
      activeColor: Colors.brown,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Family Panel"),
        backgroundColor: Colors.brown,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Linked Profiles", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text("You can link your account with your children's profiles to help them in their marriage search journey."),
            const SizedBox(height: 16),
            _buildProfileCard("Fatima Khan", "26 years old", "daughter", "https://via.placeholder.com/48", 87, 12),
            _buildProfileCard("Ahmed Khan", "28 years old", "son", "https://via.placeholder.com/48", 92, 8),
            const SizedBox(height: 24),
            const Text("Profile Management", style: TextStyle(fontWeight: FontWeight.bold)),
            Card(
              margin: const EdgeInsets.only(top: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: [
                  _buildToggle("Approve all matches first", true),
                  _buildToggle("Allow direct messaging", false),
                  _buildToggle("Notify of all profile activity", true),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        onTap: (index) {
          if (index == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const FirasaPersonalityScreen()),
            );
          }
        },
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.insights), label: ''), // 4th button: opens Firasa Insight
        ],
      ),
    );
  }
}
