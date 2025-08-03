import 'package:flutter/material.dart';
import 'family_members_screen.dart'; // Ensure this import exists

class FamilyPanelScreen extends StatelessWidget {
  const FamilyPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF008080);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Family Panel'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          // Tabs
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTab('Virtual Meetings', true, () {}),
                _buildTab('Family Members', false, () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const FamilyMembersScreen(),
                    ),
                  );
                }),
                _buildTab('Shared Conversations', false, () {}),
              ],
            ),
          ),

          const Divider(height: 1),

          // Scrollable Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Virtual Meeting Room Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F8F8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Virtual Meeting Room',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Connect with your match’s family members in a safe and structured online room.',
                          style: TextStyle(fontSize: 14),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'You can invite multiple family members for a group video call. Scheduling templates are available below.',
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Active Meeting Section
                  _activeMeetingCard(),

                  const SizedBox(height: 20),

                  // Scheduled Meetings
                  const Text(
                    'Scheduled Meetings',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _meetingCard('Rukhsati Discussion with Osama\'s Family'),
                  const SizedBox(height: 12),
                  _meetingCard('Mehr Discussion with Ahmed\'s Family'),

                  const SizedBox(height: 20),

                  // Meeting Templates
                  const Text(
                    'Meeting Templates',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _templateCard('Initial Family Introduction'),
                  const SizedBox(height: 12),
                  _templateCard('Rukhsati Engagement Ceremony'),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: primaryColor,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Panel'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }

  Widget _buildTab(String title, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: isSelected
            ? const BoxDecoration(
                border: Border(
                  bottom: BorderSide(width: 3, color: Color(0xFF008080)),
                ),
              )
            : null,
        child: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? const Color(0xFF008080) : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _activeMeetingCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Active Meeting',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('Meeting with Ahmad’s Parents at 6:00 PM'),
          const SizedBox(height: 10),
          Container(
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(child: Icon(Icons.videocam, size: 40)),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Icon(Icons.mic),
              Icon(Icons.videocam),
              Icon(Icons.volume_up),
              Icon(Icons.more_vert),
              Icon(Icons.call_end, color: Colors.red),
            ],
          ),
          const SizedBox(height: 10),
          Center(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFB19F88),
              ),
              child: const Text('Join Call'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _meetingCard(String title) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(radius: 20, backgroundColor: Colors.black),
              const SizedBox(width: 10),
              Expanded(child: Text(title)),
              const Icon(Icons.edit, size: 20),
              const SizedBox(width: 6),
              const Icon(Icons.delete, size: 20),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: const [
              Icon(Icons.people),
              SizedBox(width: 5),
              Text('4 Family Members'),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFB19F88),
                  ),
                  child: const Text('Start Now'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  child: const Text('Invite More'),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _templateCard(String title) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text(
            'A structured meeting to introduce both families and discuss wedding steps.',
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFB19F88),
            ),
            child: const Text('Use Template'),
          ),
        ],
      ),
    );
  }
}
