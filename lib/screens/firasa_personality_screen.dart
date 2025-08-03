import 'package:flutter/material.dart';

class FirasaPersonalityScreen extends StatelessWidget {
  const FirasaPersonalityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Firasa Analysis'),
          const SizedBox(height: 8),
          _descriptionBox(
            "Personality insights based on Islamic tradition\n\n"
            "Firasa is the Islamic concept of insight and intuition. Our analysis combines traditional Firasa principles with modern personality psychology to provide deeper understanding of compatibility.\n\n"
            "⚠️ This analysis is meant as a guide to help you understand potential compatibility, not as a definitive assessment.",
          ),
          const SizedBox(height: 20),

          _sectionTitle('Your Personality Profile'),
          const Text(
            "Based on your photos and interactions",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),

          _traitBar('Emotional Intelligence', 85),
          _traitBar('Communication Style', 78),
          _traitBar('Conflict Resolution', 92),
          _traitBar('Adaptability', 88),

          const SizedBox(height: 24),
          _sectionTitle('Key Insights'),
          _bulletText("You are thoughtful and analytical, taking time to consider decisions carefully."),
          _bulletText("Your compassionate nature makes you attentive to others’ needs."),
          _bulletText("Your patience allows you to build deep relationships. You value honesty and clear communication."),

          const SizedBox(height: 24),
          _infoBox("Trustworthiness", "You value honesty and integrity in all relationships. Others can rely on your word and commitment."),
          _infoBox("Compassion", "You show genuine care for others’ wellbeing and are attentive to their emotional needs."),
          _infoBox("Patience", "You remain calm under pressure and give relationships time to develop naturally."),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }

  Widget _descriptionBox(String text) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.withOpacity(0.2)),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 14, color: Colors.black87),
      ),
    );
  }

  Widget _traitBar(String title, int percent) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$title - $percent%"),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: percent / 100,
          minHeight: 8,
          backgroundColor: Colors.grey[300],
          valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _bulletText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ", style: TextStyle(fontSize: 16)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoBox(String title, String content) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 6),
          Text(
            content,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
