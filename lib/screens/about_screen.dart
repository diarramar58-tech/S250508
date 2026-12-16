import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          _ContactCard(
            icon: Icons.location_on_outlined,
            title: 'Adresse',
            value: 'Adresse de la boutique à renseigner',
          ),
          SizedBox(height: 12),
          _ContactCard(
            icon: Icons.schedule_outlined,
            title: 'Horaires',
            value: 'Horaires à renseigner',
          ),
          SizedBox(height: 12),
          _ContactCard(
            icon: Icons.phone_outlined,
            title: 'Téléphone',
            value: 'Numéro de téléphone à renseigner',
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _ContactCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFE8EDF3)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE6F2FC),
          foregroundColor: const Color(0xFF1677C8),
          child: Icon(icon),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(value),
        ),
      ),
    );
  }
}
