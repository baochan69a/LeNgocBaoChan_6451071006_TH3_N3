import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/profile.dart';
import '../../data/profile_database.dart';
import 'edit_profile_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  UserProfile? _profile;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final profile = await ProfileDatabase.active.readLatestProfile();
    if (!mounted) return;
    setState(() {
      _profile = profile;
      _isLoading = false;
    });
  }

  Future<void> _openEditor() async {
    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfilePage(profile: _profile),
      ),
    );

    if (changed == true) {
      await _loadProfile();
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = _profile;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            const _AppBackground(),
            Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 104),
                  child: Column(
                    children: [
                      _ProfileHeader(
                        hasProfile: profile != null,
                        onEdit: _openEditor,
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(28, 16, 28, 0),
                        child: _isLoading
                            ? const Padding(
                                padding: EdgeInsets.only(top: 40),
                                child: CircularProgressIndicator(
                                  color: AppColors.primary,
                                ),
                              )
                            : Column(
                                children: [
                                  _ProfileMenuCard(
                                    icon: Icons.person_outline,
                                    title: 'About me',
                                    value: profile?.aboutMe,
                                  ),
                                  const SizedBox(height: 12),
                                  _ProfileMenuCard(
                                    icon: Icons.work_outline,
                                    title: 'Work experience',
                                    value: profile?.workExperience,
                                  ),
                                  const SizedBox(height: 12),
                                  _ProfileMenuCard(
                                    icon: Icons.school_outlined,
                                    title: 'Education',
                                    value: profile?.education,
                                  ),
                                  const SizedBox(height: 12),
                                  _ProfileMenuCard(
                                    icon: Icons.auto_awesome_outlined,
                                    title: 'Skill',
                                    value: profile?.skills,
                                    isChipList: true,
                                  ),
                                  const SizedBox(height: 12),
                                  _ProfileMenuCard(
                                    icon: Icons.language,
                                    title: 'Language',
                                    value: profile?.languages,
                                    isChipList: true,
                                  ),
                                  const SizedBox(height: 12),
                                  _ProfileMenuCard(
                                    icon: Icons.workspace_premium_outlined,
                                    title: 'Appreciation',
                                    value: profile?.appreciation,
                                  ),
                                  const SizedBox(height: 12),
                                  _ProfileMenuCard(
                                    icon: Icons.description_outlined,
                                    title: 'Resume',
                                    value: profile?.resume,
                                  ),
                                ],
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const _ProfileBottomNav(),
    );
  }
}

class _AppBackground extends StatelessWidget {
  const _AppBackground();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: const BoxDecoration(color: AppColors.background),
        child: Stack(
          children: [
            Positioned(
              top: 96,
              right: -132,
              child: Opacity(
                opacity: 0.085,
                child: Image.asset(
                  'assets/Icon profile.png',
                  width: 300,
                  height: 300,
                ),
              ),
            ),
            Positioned(
              top: 310,
              left: -36,
              child: Container(
                width: 260,
                height: 92,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.38),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.38),
                  ),
                ),
                transform: Matrix4.rotationZ(-0.12),
              ),
            ),
            Positioned(
              bottom: 96,
              right: -44,
              child: Container(
                width: 230,
                height: 78,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.035),
                  borderRadius: BorderRadius.circular(24),
                ),
                transform: Matrix4.rotationZ(0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.hasProfile, required this.onEdit});

  final bool hasProfile;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -38,
            top: -32,
            child: _HeaderBubble(size: 160, opacity: 0.18),
          ),
          Positioned(
            right: 34,
            top: -70,
            child: _HeaderBubble(size: 150, opacity: 0.12),
          ),
          Positioned(
            left: -50,
            top: -45,
            child: _HeaderBubble(size: 160, opacity: 0.14),
          ),
          Positioned(
            right: 18,
            top: 18,
            child: Row(
              children: [
                _HeaderIconButton(
                  icon: Icons.near_me_outlined,
                  onPressed: () {},
                ),
                const SizedBox(width: 8),
                _HeaderIconButton(
                  icon: Icons.settings_outlined,
                  onPressed: () {},
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 36, 18, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Profile',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  hasProfile
                      ? 'Profile information saved'
                      : 'No profile information yet',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.72),
                    fontSize: 12,
                  ),
                ),
                const Spacer(),
                Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    key: const ValueKey('edit-profile-button'),
                    onTap: onEdit,
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      height: 30,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            hasProfile ? 'Edit profile' : 'Create profile',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Icon(
                            Icons.edit_outlined,
                            color: Colors.white,
                            size: 13,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderBubble extends StatelessWidget {
  const _HeaderBubble({required this.size, required this.opacity});

  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.headerShape.withValues(alpha: opacity),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Icon(icon, color: Colors.white, size: 17),
    );
  }
}

class _ProfileMenuCard extends StatelessWidget {
  const _ProfileMenuCard({
    required this.icon,
    required this.title,
    this.value,
    this.isChipList = false,
  });

  final IconData icon;
  final String title;
  final String? value;
  final bool isChipList;

  @override
  Widget build(BuildContext context) {
    final content = value?.trim() ?? '';
    final hasContent = content.isNotEmpty;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 16, 16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 18,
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
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textDark,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              _CircleAction(icon: hasContent ? Icons.edit_outlined : Icons.add),
            ],
          ),
          if (hasContent) ...[
            const SizedBox(height: 16),
            if (isChipList)
              _ChipWrap(labels: _splitValues(content))
            else
              Text(
                content,
                style: const TextStyle(
                  color: AppColors.textLight,
                  fontSize: 12,
                  height: 1.45,
                ),
              ),
          ],
        ],
      ),
    );
  }

  List<String> _splitValues(String text) {
    return text
        .split(',')
        .map((value) => value.trim())
        .where((value) => value.isNotEmpty)
        .toList();
  }
}

class _CircleAction extends StatelessWidget {
  const _CircleAction({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(
        color: AppColors.softAccent,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.accent, size: 15),
    );
  }
}

class _ChipWrap extends StatelessWidget {
  const _ChipWrap({required this.labels});

  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: labels
          .map(
            (label) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              decoration: BoxDecoration(
                color: AppColors.chipBackground,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                label,
                style: const TextStyle(
                  color: AppColors.textLight,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _ProfileBottomNav extends StatelessWidget {
  const _ProfileBottomNav();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 430),
        child: Container(
          height: 76,
          margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _NavIcon(icon: Icons.home_outlined, isActive: false),
              _NavIcon(icon: Icons.group_outlined, isActive: true),
              Container(
                width: 38,
                height: 38,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 22),
              ),
              _NavIcon(icon: Icons.chat_bubble_outline, isActive: false),
              _NavIcon(icon: Icons.bookmark_border, isActive: false),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavIcon extends StatelessWidget {
  const _NavIcon({required this.icon, required this.isActive});

  final IconData icon;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      color: isActive ? AppColors.accent : AppColors.mutedText,
      size: 21,
    );
  }
}
