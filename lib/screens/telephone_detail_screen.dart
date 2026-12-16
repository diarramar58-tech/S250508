import 'package:flutter/material.dart';

import '../models/telephone.dart';
import 'about_screen.dart';

class TelephoneDetailScreen extends StatelessWidget {
  final Telephone telephone;

  const TelephoneDetailScreen({super.key, required this.telephone});

  void _openAbout(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (context) => const AboutScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(telephone.nom),
        actions: [
          IconButton(
            tooltip: 'À propos',
            icon: const Icon(Icons.info_outline),
            onPressed: () => _openAbout(context),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                telephone.image,
                height: 250,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 16),
              Text(telephone.nom, style: const TextStyle(fontSize: 26)),
              const SizedBox(height: 8),
              Text('Marque : ${telephone.marque}'),
              Text('Prix : ${telephone.prixFormate}'),
              Text('Mémoire : ${telephone.memoire}'),
              const SizedBox(height: 16),
              const Text(
                'Description',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(telephone.description),
            ],
          ),
        ),
      ),
    );
  }
}
