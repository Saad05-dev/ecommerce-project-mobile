import 'package:flutter/material.dart';
import '../../../auth/data/auth_service.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../../shared/widgets/custom_text_field.dart';
import '../../../../core/theme/app_colors.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final AuthService _authService = AuthService();
  final _nameController = TextEditingController();

  String name = '';
  String email = '';

  bool isLoading = true;
  bool isSaving = false;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    setState(() {
      isLoading = true;
      hasError = false;
    });

    try {
      final data = await _authService.getProfile();

      if (!mounted) return;

      if (data == null) {
        throw Exception('Profile not found');
      }

      setState(() {
        name = data['name'] ?? '';
        email = data['email'] ?? '';
        _nameController.text = name;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        hasError = true;
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> saveProfile() async {
    String newName = _nameController.text.trim();

    if (newName.length < 2 || newName.length > 50) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Name must contain 2 to 50 characters'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      isSaving = true;
    });

    try {
      await _authService.updateProfile(newName);

      if (!mounted) return;

      setState(() {
        name = newName;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not update profile'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: const Text('My Profile'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : hasError
              ? Center(
                  child: ElevatedButton(
                    onPressed: loadProfile,
                    child: const Text('Retry'),
                  ),
                )
              : Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 450,
                      ),
                      child: Column(
                        children: [
                          const CircleAvatar(
                            radius: 55,
                            backgroundColor: AppColors.primary,
                            child: Icon(
                              Icons.person_outline,
                              size: 65,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            email,
                            style: const TextStyle(
                              color: AppColors.textMuted,
                            ),
                          ),
                          const SizedBox(height: 40),
                          CustomTextField(
                            controller: _nameController,
                            label: 'Full Name',
                            hint: 'Enter your full name',
                          ),
                          const SizedBox(height: 24),
                          CustomButton(
                            text: 'Save Changes',
                            onPressed: saveProfile,
                            isLoading: isSaving,
                          ),
                          const SizedBox(height: 16),
                          TextButton.icon(
                            onPressed: isSaving
                                ? null
                                : () async {
                                    await _authService.logout();
                                  },
                            icon: const Icon(Icons.logout),
                            label: const Text('Logout'),
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
    );
  }
}