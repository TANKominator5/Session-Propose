// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:session_propose/screens/admin_screen.dart';
import 'package:session_propose/widgets/proposal_form.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openProposalForm(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => const ProposalForm(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Session Propose'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (ctx) => const AdminScreen()),
              );
            },
            child: const Text('Organizer View', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.speaker_notes, size: 80, color: Colors.blue),
              const SizedBox(height: 20),
              Text(
                'Welcome to Session Propose',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                'Submit your tech workshop and conference session proposals easily and effectively.',
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openProposalForm(context),
        icon: const Icon(Icons.add),
        label: const Text('Propose a Session'),
      ),
    );
  }
}