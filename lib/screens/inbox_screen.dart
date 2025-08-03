import 'package:flutter/material.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inbox', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0.5,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _topBanner(
              icon: Icons.shield_outlined,
              title: 'Safety & Privacy Protected',
              description: 'All conversations are monitored for your safety',
              buttonText: 'Learn More',
              color: Colors.brown.shade100,
            ),
            const SizedBox(height: 12),
            _topBanner(
              icon: Icons.verified_user_outlined,
              title: 'Halal Mode Active',
              description: 'Wali can view all conversations',
              buttonText: 'Settings',
              color: Colors.green.shade100,
            ),
            const SizedBox(height: 24),

            const Text('ACTIVE CONVERSATIONS',
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey)),

            const SizedBox(height: 12),
            _conversationTile(
              imageUrl: 'https://i.pravatar.cc/100?img=1',
              name: 'Ahmed Ibrahim',
              verified: true,
              message:
                  'Wa alaikum assalam! Yes, I would be interested in discussing that further.',
              time: '2m ago',
              match: '92%',
              aiVerified: true,
              unreadCount: 2,
            ),
            _conversationTile(
              imageUrl: 'https://i.pravatar.cc/100?img=2',
              name: 'Omar Farooq',
              verified: true,
              message:
                  'I’d be happy to tell you more about my business. It’s in the tech industry.',
              time: '2d ago',
              match: '92%',
              aiVerified: true,
              unreadCount: 0,
            ),

            const SizedBox(height: 24),
            const Text('Pending Requests',
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey)),
            const SizedBox(height: 12),

            _pendingRequestTile(
              imageUrl: 'https://i.pravatar.cc/100?img=3',
              name: 'Aisha Malik',
              match: '82%',
              isNew: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _topBanner({
    required IconData icon,
    required String title,
    required String description,
    required String buttonText,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Icon(icon, color: Colors.black54),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text(description, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Text(buttonText,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.brown)),
          )
        ],
      ),
    );
  }

  Widget _conversationTile({
    required String imageUrl,
    required String name,
    required String message,
    required String time,
    required String match,
    required bool aiVerified,
    required bool verified,
    required int unreadCount,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 26, backgroundImage: NetworkImage(imageUrl)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15)),
                    const SizedBox(width: 6),
                    if (verified)
                      const Icon(Icons.verified, color: Colors.blue, size: 16),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: const TextStyle(color: Colors.black87, fontSize: 13),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _badge(match, color: Colors.grey.shade200),
                    const SizedBox(width: 6),
                    if (aiVerified) _badge("AI + Human Verified"),
                  ],
                )
              ],
            ),
          ),
          Column(
            children: [
              Text(time,
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
              const SizedBox(height: 8),
              if (unreadCount > 0)
                CircleAvatar(
                  backgroundColor: Colors.green,
                  radius: 10,
                  child: Text(
                    unreadCount.toString(),
                    style: const TextStyle(fontSize: 12, color: Colors.white),
                  ),
                ),
            ],
          )
        ],
      ),
    );
  }

  Widget _pendingRequestTile({
    required String imageUrl,
    required String name,
    required String match,
    required bool isNew,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 26, backgroundImage: NetworkImage(imageUrl)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15)),
                    const SizedBox(width: 6),
                    if (isNew)
                      Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.red.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text("New",
                            style: TextStyle(
                                fontSize: 11, color: Colors.redAccent)),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                _badge("$match Match", color: Colors.grey.shade200),
              ],
            ),
          ),
          Row(
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                ),
                onPressed: () {},
                child: const Text("Accept"),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () {},
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _badge(String text, {Color? color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color ?? Colors.green.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 11, color: Colors.black87),
      ),
    );
  }
}
