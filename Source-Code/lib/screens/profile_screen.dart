import 'package:material_ui/material_ui.dart';

import '../auth/services/auth_service.dart';
import '../models/user_profile.dart';
import '../routes/app_routes.dart';
import '../services/user_profile_service.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void> _logout() async {
    await AuthService.instance.signOut();
    if (!mounted) return;
    Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.welcome, (_) => false);
  }

  Future<void> _openEditProfile(UserProfile profile) async {
    final updated = await Navigator.of(context).push<UserProfile>(
      MaterialPageRoute<UserProfile>(
        builder: (_) => EditProfileScreen(profile: profile),
      ),
    );
    if (updated != null && mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final user = AuthService.instance.currentUser;
    final profile = UserProfileService.instance.getProfile(
      uid: user?.uid ?? 'guest',
      fallbackName: user?.fullName ?? 'Guest Adopter',
      fallbackEmail: user?.email ?? '',
      fallbackPhone: user?.phoneNumber ?? '',
    );

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 34,
                        backgroundColor: scheme.primaryContainer,
                        backgroundImage: (profile.photoUrl != null && profile.photoUrl!.isNotEmpty)
                            ? NetworkImage(profile.photoUrl!)
                            : null,
                        child: (profile.photoUrl == null || profile.photoUrl!.isEmpty)
                            ? Icon(Icons.person_rounded, size: 34, color: scheme.primary)
                            : null,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              profile.fullName,
                              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              profile.email.isEmpty
                                  ? 'Sign in to sync your saved dogs'
                                  : profile.email,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton.outlined(
                        onPressed: () => _openEditProfile(profile),
                        icon: const Icon(Icons.edit_outlined, size: 20),
                        tooltip: 'Edit Profile',
                      ),
                    ],
                  ),
                  if (profile.phoneNumber.isNotEmpty || profile.address.isNotEmpty) ...[
                    const Divider(height: 24),
                    if (profile.phoneNumber.isNotEmpty)
                      Row(
                        children: [
                          Icon(Icons.phone_outlined, size: 16, color: scheme.primary),
                          const SizedBox(width: 8),
                          Text(profile.phoneNumber, style: theme.textTheme.bodyMedium),
                        ],
                      ),
                    if (profile.address.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.location_on_outlined, size: 16, color: scheme.primary),
                          const SizedBox(width: 8),
                          Expanded(child: Text(profile.address, style: theme.textTheme.bodyMedium)),
                        ],
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          if (user == null) ...[
            _MenuTile(
              icon: Icons.login_rounded,
              title: 'Login',
              subtitle: 'Sign in with your account',
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.login),
            ),
            _MenuTile(
              icon: Icons.person_add_outlined,
              title: 'Registration',
              subtitle: 'Create a new FurryAdopt account',
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.register),
            ),
          ],
          _MenuTile(
            icon: Icons.explore_outlined,
            title: 'Explore Dogs',
            subtitle: 'Browse dogs by city and breed',
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.explore),
          ),
          _MenuTile(
            icon: Icons.favorite_outline_rounded,
            title: 'Favorites',
            subtitle: 'View your saved dogs',
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.favorites),
          ),
          _MenuTile(
            icon: Icons.assignment_outlined,
            title: 'Adoption Requests',
            subtitle: 'Check application status',
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.adoptionRequests),
          ),
          _MenuTile(
            icon: Icons.settings_outlined,
            title: 'Settings',
            subtitle: 'Notifications, theme & preferences',
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.settings),
          ),
          _MenuTile(
            icon: Icons.admin_panel_settings_outlined,
            title: 'Admin Dashboard',
            subtitle: 'Manage listings and requests',
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.adminDashboard),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _logout,
            icon: const Icon(Icons.logout_rounded),
            label: Text(user == null ? 'Back to Welcome' : 'Logout'),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}
