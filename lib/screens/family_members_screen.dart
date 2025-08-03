import 'package:flutter/material.dart';

class FamilyMembersScreen extends StatefulWidget {
  const FamilyMembersScreen({super.key});

  @override
  State<FamilyMembersScreen> createState() => _FamilyMembersScreenState();
}

class _FamilyMembersScreenState extends State<FamilyMembersScreen> {
  String selectedTab = 'Family Members';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFC29B61),
        title: const Text(
          'Family Panel',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          _buildTopTabs(),
          const SizedBox(height: 10),
          Expanded(child: _buildContent()),
        ],
      ),
    );
  }

  Widget _buildTopTabs() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.white,
      child: Row(
        children: [
          _buildTab('Family Members'),
          const SizedBox(width: 16),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/shared_conversations');
            },
            child: Text(
              'Shared Conversations',
              style: TextStyle(
                color: selectedTab == 'Shared Conversations'
                    ? const Color(0xFFC29B61)
                    : Colors.grey,
                fontWeight: selectedTab == 'Shared Conversations'
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String title) {
    final bool isSelected = selectedTab == title;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = title;
        });
      },
      child: Text(
        title,
        style: TextStyle(
          color: isSelected ? const Color(0xFFC29B61) : Colors.grey,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildContent() {
    // Replace this with your actual Family Members list UI
    return ListView.builder(
      itemCount: 10, // Dummy count
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        return Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Color(0xFFC29B61),
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: Text('Family Member ${index + 1}'),
            subtitle: const Text('Relationship'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Future: Navigate to individual profile or detail
            },
          ),
        );
      },
    );
  }
}
