import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/custom_widgets.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final profile = context.read<UserProvider>().profile;
      if (profile != null) {
        _nameController.text = profile.name;
        _phoneController.text = profile.phone;
      }
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final uid = context.read<AuthProvider>().currentUserId;
    if (uid == null) return;
    final userProvider = context.read<UserProvider>();
    final success = await userProvider.updateProfile(uid, {
      'name': _nameController.text.trim(),
      'phone': _phoneController.text.trim(),
    });
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(success ? 'Profile updated!' : 'Update failed.'),
        backgroundColor: success ? Colors.green.shade700 : Colors.red.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
    if (success) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final profile = userProvider.profile;

    return Scaffold(
      appBar: AppBar(title: const Text('PERSONAL INFORMATION')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('ACCOUNT DETAILS',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    letterSpacing: 1)),
            const SizedBox(height: 20),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                  labelText: 'Full Name', hintText: 'Jane Doe'),
            ),
            const SizedBox(height: 16),
            // Email (read-only)
            TextField(
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'Email Address',
                hintText: profile?.email ?? '',
                helperText: 'Email cannot be changed',
                suffixIcon: const Icon(Icons.lock_outline, size: 18),
              ),
              controller: TextEditingController(text: profile?.email ?? ''),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                  labelText: 'Phone Number', hintText: '+94 77 123 4567'),
            ),
            const SizedBox(height: 40),
            userProvider.isSaving
                ? const Center(child: CircularProgressIndicator())
                : AureliaButton(text: 'Save Changes', onPressed: _save),
          ],
        ),
      ),
    );
  }
}
