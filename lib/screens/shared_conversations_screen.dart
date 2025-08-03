import 'package:flutter/material.dart';
import '/screens/linked_profiles_screen.dart';

class SharedConversationsScreen extends StatefulWidget {
  const SharedConversationsScreen({Key? key}) : super(key: key);

  @override
  State<SharedConversationsScreen> createState() =>
      _SharedConversationsScreenState();
}

class _SharedConversationsScreenState
    extends State<SharedConversationsScreen> {
  final Color highlightColor = const Color(0xFFC29B61);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Family Panel"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Row(
            children: [
              // ✅ Shared Conversations tab (highlighted)
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: highlightColor, width: 3),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "Shared Conversations",
                      style: TextStyle(
                        color: highlightColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              // ❌ Linked Profiles tab (clickable)
              Expanded(
                child: InkWell(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const LinkedProfilesScreen()),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: const Center(
                      child: Text(
                        "Linked Profiles",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 1),

          Expanded(child: _buildSharedConversations()),
        ],
      ),
    );
  }

  Widget _buildSharedConversations() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildConversationCard(
          name: "Ahmed Ibrahim",
          match: "92% Match",
          time: "2h ago",
          sharedWith: "Father, Mother",
          message:
              "Wa alaikum assalam! Yes, I would be interested in discussing that further...",
        ),
        _buildConversationCard(
          name: "Omar Farooq",
          match: "95% Match",
          time: "1d ago",
          sharedWith: "Father",
          message:
              "I'd be happy to tell you more about my business. It's in the tech industry...",
        ),
        _buildConversationCard(
          name: "Khalid Rahman",
          match: "88% Match",
          time: "1d ago",
          sharedWith: "Mother, Brother",
          message:
              "I believe family is the foundation of a strong marriage. My parents taught me...",
        ),
        const SizedBox(height: 24),
        const Text(
          "Conversation Privacy Settings",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        _buildToggleSetting("Share new matches with family", true),
        _buildToggleSetting("Allow family to message matches", true),
        _buildToggleSetting("Notify family of new conversations", true),
        _buildToggleSetting("Autoshare serious conversations", true),
      ],
    );
  }

  Widget _buildConversationCard({
    required String name,
    required String match,
    required String time,
    required String sharedWith,
    required String message,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.grey.shade300,
          child: const Icon(Icons.person, color: Colors.white),
        ),
        title: Text("$name  •  $match",
            style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Shared with: $sharedWith"),
            const SizedBox(height: 4),
            Text("Last message: $message"),
          ],
        ),
        trailing: Text(time, style: const TextStyle(fontSize: 12)),
        isThreeLine: true,
      ),
    );
  }

  Widget _buildToggleSetting(String title, bool initialValue) {
    return SwitchListTile(
      value: initialValue,
      onChanged: (val) {
        // Add your logic here
      },
      title: Text(title),
      activeColor: highlightColor,
    );
  }
}
