import 'package:flutter/material.dart';

import '../models/telephones_data.dart';
import '../widgets/telephone_card.dart';
import 'about_screen.dart';
import 'telephone_detail_screen.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  void _openAbout(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (context) => const AboutScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalogue'),
        actions: [
          IconButton(
            tooltip: 'À propos',
            icon: const Icon(Icons.info_outline),
            onPressed: () => _openAbout(context),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: telephones.length,
        itemBuilder: (context, index) {
          final telephone = telephones[index];
          return TelephoneCard(
            telephone: telephone,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      TelephoneDetailScreen(telephone: telephone),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
