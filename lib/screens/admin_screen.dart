// lib/screens/admin_screen.dart
import 'package:flutter/material.dart';
import 'package:session_propose/main.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final Stream<List<Map<String, dynamic>>> _proposalsStream = supabase
      .from('proposals')
      .stream(primaryKey: ['id']).order('created_at', ascending: false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Submitted Proposals'),
      ),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: _proposalsStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No proposals submitted yet.'));
          }

          final proposals = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: proposals.length,
            itemBuilder: (context, index) {
              final proposal = proposals[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        proposal['session_title'] ?? 'No Title',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'By: ${proposal['speaker_name'] ?? 'N/A'} (${proposal['speaker_expertise'] ?? 'N/A'})',
                        style: const TextStyle(fontStyle: FontStyle.italic),
                      ),
                      const Divider(height: 20),
                      Text(proposal['session_description'] ?? ''),
                      const SizedBox(height: 12),
                      _buildSectionTitle('Highlights'),
                      Text(proposal['highlights'] ?? 'No highlights provided.'),
                      const SizedBox(height: 12),
                      _buildSectionTitle('Constraints'),
                      Text(proposal['constraints']?.isNotEmpty == true
                          ? proposal['constraints']
                          : 'None'),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.black54,
      ),
    );
  }
}