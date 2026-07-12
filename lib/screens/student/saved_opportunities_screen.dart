import 'package:flutter/material.dart';

class SavedOpportunitiesScreen extends StatelessWidget {
  const SavedOpportunitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Opportunities')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Saved opportunities are written to Firestore. A full saved list can be added as a future improvement.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}