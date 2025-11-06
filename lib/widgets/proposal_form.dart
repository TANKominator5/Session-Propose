// lib/widgets/proposal_form.dart
import 'package:flutter/material.dart';
import 'package:session_propose/main.dart';

class ProposalForm extends StatefulWidget {
  const ProposalForm({super.key});

  @override
  State<ProposalForm> createState() => _ProposalFormState();
}

class _ProposalFormState extends State<ProposalForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _speakerNameController = TextEditingController();
  final _speakerExpertiseController = TextEditingController();
  final _highlightsController = TextEditingController();
  final _constraintsController = TextEditingController();

  Future<void> _submitProposal() async {
    print('--- Submit button pressed ---'); // 1. Check if the button press is registered

    final isFormValid = _formKey.currentState?.validate() ?? false;
    print('Is form valid? $isFormValid'); // 2. Check if validation is passing

    if (isFormValid) {
      setState(() {
        _isLoading = true;
      });

      print('--- Attempting to insert data into Supabase ---'); // 3. Check if we're trying to send data

      try {
        await supabase.from('proposals').insert({
          'session_title': _titleController.text.trim(),
          'session_description': _descriptionController.text.trim(),
          'speaker_name': _speakerNameController.text.trim(),
          'speaker_expertise': _speakerExpertiseController.text.trim(),
          'highlights': _highlightsController.text.trim(),
          'constraints': _constraintsController.text.trim(),
        });

        print('--- Supabase insert successful ---'); // 4. Check if the insert succeeded

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Proposal submitted successfully!'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.of(context).pop(); // Close the modal
        }
      } catch (e) {
        // 5. This is CRITICAL. We need to see if there's an error.
        print('--- SUPABASE ERROR ---');
        print(e);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('An error occurred: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _speakerNameController.dispose();
    _speakerExpertiseController.dispose();
    _highlightsController.dispose();
    _constraintsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(
          top: 20,
          left: 20,
          right: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Submit a Session Proposal',
                  style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 20),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Session Title'),
                validator: (value) =>
                value!.isEmpty ? 'Please enter a title' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Session Description'),
                maxLines: 3,
                validator: (value) =>
                value!.isEmpty ? 'Please enter a description' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _speakerNameController,
                decoration: const InputDecoration(labelText: 'Speaker Name'),
                validator: (value) =>
                value!.isEmpty ? 'Please enter your name' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _speakerExpertiseController,
                decoration: const InputDecoration(
                    labelText: 'Speaker Expertise (e.g., Flutter, Supabase)'),
                validator: (value) =>
                value!.isEmpty ? 'Please describe your expertise' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _highlightsController,
                decoration: const InputDecoration(
                  labelText: 'Session Highlights',
                  hintText: '• What makes this session unique?\n• Key takeaways for attendees.',
                ),
                maxLines: 4,
                validator: (value) =>
                value!.isEmpty ? 'Please add highlights' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _constraintsController,
                decoration: const InputDecoration(
                  labelText: 'Constraints or Requirements',
                  hintText: '• e.g., Requires specific software\n• Session length: 45 minutes',
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submitProposal,
                  child: Text(_isLoading ? 'Submitting...' : 'Submit Proposal'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}