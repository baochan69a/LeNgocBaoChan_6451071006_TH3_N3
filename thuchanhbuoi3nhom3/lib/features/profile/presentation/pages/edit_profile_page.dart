import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/profile.dart';
import '../../data/profile_database.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key, this.profile});

  final UserProfile? profile;

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _fullNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _locationController;
  late final TextEditingController _aboutMeController;
  late final TextEditingController _workExperienceController;
  late final TextEditingController _educationController;
  late final TextEditingController _skillsController;
  late final TextEditingController _languagesController;
  late final TextEditingController _appreciationController;
  late final TextEditingController _resumeController;

  bool _isSaving = false;

  bool get _isEditing => widget.profile?.id != null;

  @override
  void initState() {
    super.initState();
    final profile = widget.profile;
    _fullNameController = TextEditingController(text: profile?.fullName ?? '');
    _emailController = TextEditingController(text: profile?.email ?? '');
    _locationController = TextEditingController(text: profile?.location ?? '');
    _aboutMeController = TextEditingController(text: profile?.aboutMe ?? '');
    _workExperienceController = TextEditingController(
      text: profile?.workExperience ?? '',
    );
    _educationController = TextEditingController(
      text: profile?.education ?? '',
    );
    _skillsController = TextEditingController(text: profile?.skills ?? '');
    _languagesController = TextEditingController(
      text: profile?.languages ?? '',
    );
    _appreciationController = TextEditingController(
      text: profile?.appreciation ?? '',
    );
    _resumeController = TextEditingController(text: profile?.resume ?? '');
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _locationController.dispose();
    _aboutMeController.dispose();
    _workExperienceController.dispose();
    _educationController.dispose();
    _skillsController.dispose();
    _languagesController.dispose();
    _appreciationController.dispose();
    _resumeController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final profile = UserProfile(
      id: widget.profile?.id,
      fullName: _fullNameController.text.trim(),
      email: _emailController.text.trim(),
      location: _locationController.text.trim(),
      aboutMe: _aboutMeController.text.trim(),
      workExperience: _workExperienceController.text.trim(),
      education: _educationController.text.trim(),
      skills: _skillsController.text.trim(),
      languages: _languagesController.text.trim(),
      appreciation: _appreciationController.text.trim(),
      resume: _resumeController.text.trim(),
    );

    if (!profile.hasContent) {
      _showMessage('Nhap it nhat mot thong tin profile.');
      return;
    }

    setState(() => _isSaving = true);
    try {
      if (_isEditing) {
        await ProfileDatabase.active.updateProfile(profile);
      } else {
        await ProfileDatabase.active.createProfile(profile);
      }
      if (!mounted) return;
      Navigator.pop(context, true);
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  Future<void> _deleteProfile() async {
    final id = widget.profile?.id;
    if (id == null) return;

    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete profile'),
        content: const Text('Delete all saved profile information?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('CANCEL'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('DELETE'),
          ),
        ],
      ),
    );

    if (shouldDelete != true) return;

    setState(() => _isSaving = true);
    try {
      await ProfileDatabase.active.deleteProfile(id);
      if (!mounted) return;
      Navigator.pop(context, true);
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            const _EditBackground(),
            Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(28, 14, 28, 24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        _EditHeader(onBack: () => Navigator.pop(context)),
                        const SizedBox(height: 18),
                        const _ProfileIdentity(),
                        const SizedBox(height: 20),
                        _TextSectionCard(
                          icon: Icons.person_outline,
                          title: 'Full name',
                          controller: _fullNameController,
                          hintText: 'Enter full name',
                        ),
                        const SizedBox(height: 12),
                        _TextSectionCard(
                          icon: Icons.mail_outline,
                          title: 'Email',
                          controller: _emailController,
                          hintText: 'Enter email',
                          keyboardType: TextInputType.emailAddress,
                          validator: _emailValidator,
                        ),
                        const SizedBox(height: 12),
                        _TextSectionCard(
                          icon: Icons.location_on_outlined,
                          title: 'Location',
                          controller: _locationController,
                          hintText: 'Enter location',
                        ),
                        const SizedBox(height: 12),
                        _TextSectionCard(
                          icon: Icons.info_outline,
                          title: 'About me',
                          controller: _aboutMeController,
                          hintText: 'Tell me about you',
                          minLines: 3,
                        ),
                        const SizedBox(height: 12),
                        _TextSectionCard(
                          icon: Icons.work_outline,
                          title: 'Work experience',
                          controller: _workExperienceController,
                          hintText: 'Enter work experience',
                          minLines: 3,
                        ),
                        const SizedBox(height: 12),
                        _TextSectionCard(
                          icon: Icons.school_outlined,
                          title: 'Education',
                          controller: _educationController,
                          hintText: 'Enter education',
                        ),
                        const SizedBox(height: 12),
                        _TextSectionCard(
                          icon: Icons.auto_awesome_outlined,
                          title: 'Skill',
                          controller: _skillsController,
                          hintText: 'Leadership, Teamwork, ...',
                        ),
                        const SizedBox(height: 12),
                        _TextSectionCard(
                          icon: Icons.language,
                          title: 'Language',
                          controller: _languagesController,
                          hintText: 'English, Vietnamese, ...',
                        ),
                        const SizedBox(height: 12),
                        _TextSectionCard(
                          icon: Icons.workspace_premium_outlined,
                          title: 'Appreciation',
                          controller: _appreciationController,
                          hintText: 'Enter appreciation',
                        ),
                        const SizedBox(height: 12),
                        _TextSectionCard(
                          icon: Icons.description_outlined,
                          title: 'Resume',
                          controller: _resumeController,
                          hintText: 'Enter resume file/name',
                        ),
                        const SizedBox(height: 18),
                        _ActionButtons(
                          isEditing: _isEditing,
                          isSaving: _isSaving,
                          onSave: _saveProfile,
                          onDelete: _deleteProfile,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String? _emailValidator(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    if (!text.contains('@')) return 'Email khong hop le';
    return null;
  }
}

class _EditBackground extends StatelessWidget {
  const _EditBackground();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: const BoxDecoration(color: AppColors.background),
        child: Stack(
          children: [
            Positioned(
              top: 92,
              left: -96,
              child: Opacity(
                opacity: 0.085,
                child: Image.asset(
                  'assets/Icon profile.png',
                  width: 250,
                  height: 250,
                ),
              ),
            ),
            Positioned(
              right: -42,
              bottom: 110,
              child: Container(
                width: 230,
                height: 78,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.42),
                  borderRadius: BorderRadius.circular(24),
                ),
                transform: Matrix4.rotationZ(0.12),
              ),
            ),
            Positioned(
              top: 330,
              left: -52,
              child: Container(
                width: 250,
                height: 84,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.035),
                  borderRadius: BorderRadius.circular(26),
                ),
                transform: Matrix4.rotationZ(-0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EditHeader extends StatelessWidget {
  const _EditHeader({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: onBack,
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.textLight,
            size: 17,
          ),
        ),
        const Expanded(
          child: Text(
            'Profile',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(width: 48),
      ],
    );
  }
}

class _ProfileIdentity extends StatelessWidget {
  const _ProfileIdentity();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _BrandAvatar(),
        SizedBox(height: 10),
        Text(
          'Profile Information',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _BrandAvatar extends StatelessWidget {
  const _BrandAvatar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 74,
      height: 74,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.primary, width: 1.5),
      ),
      child: ClipOval(
        child: Image.asset('assets/Icon profile.png', fit: BoxFit.cover),
      ),
    );
  }
}

class _TextSectionCard extends StatelessWidget {
  const _TextSectionCard({
    required this.icon,
    required this.title,
    required this.controller,
    required this.hintText,
    this.keyboardType,
    this.validator,
    this.minLines = 1,
  });

  final IconData icon;
  final String title;
  final TextEditingController controller;
  final String hintText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final int minLines;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 16, 14, 16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.accent, size: 18),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.textDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            validator: validator,
            minLines: minLines,
            maxLines: minLines == 1 ? 1 : 5,
            style: const TextStyle(color: AppColors.textDark, fontSize: 12),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: const TextStyle(
                color: AppColors.mutedText,
                fontSize: 11,
              ),
              filled: true,
              fillColor: AppColors.chipBackground,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  const _ActionButtons({
    required this.isEditing,
    required this.isSaving,
    required this.onSave,
    required this.onDelete,
  });

  final bool isEditing;
  final bool isSaving;
  final VoidCallback onSave;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: isSaving ? null : onSave,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              textStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 0,
              ),
            ),
            child: Text(isEditing ? 'UPDATE' : 'SAVE'),
          ),
        ),
        if (isEditing) ...[
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton(
              onPressed: isSaving ? null : onDelete,
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFFFF5E57),
                side: const BorderSide(color: Color(0xFFFF5E57)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                textStyle: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0,
                ),
              ),
              child: const Text('DELETE'),
            ),
          ),
        ],
      ],
    );
  }
}
