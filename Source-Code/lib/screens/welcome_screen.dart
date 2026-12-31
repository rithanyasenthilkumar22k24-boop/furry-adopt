import 'package:material_ui/material_ui.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.onGetStarted,
    this.onLogin,
    this.onRegister,
  });

  final VoidCallback onGetStarted;
  final VoidCallback? onLogin;
  final VoidCallback? onRegister;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 760;

            final heroVisual = Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    scheme.primary,
                    scheme.primary.withValues(alpha: 0.72),
                  ],
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.pets_rounded, size: 96, color: Colors.white),
                  SizedBox(height: 16),
                  Text(
                    'FurryAdopt',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Every dog deserves a loving home',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            );

            final copySection = Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: scheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.favorite_rounded, size: 15, color: scheme.secondary),
                      const SizedBox(width: 6),
                      Text(
                        'Trusted local adoption',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: scheme.onSecondaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Find your new\nbest friend today',
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Browse verified rescue dogs, save your favorites, and connect directly with shelters near you.',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: scheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 24),
                const _FeatureRow(
                  icon: Icons.verified_user_outlined,
                  label: 'Health-checked & vaccinated dogs',
                ),
                const SizedBox(height: 10),
                const _FeatureRow(
                  icon: Icons.search_rounded,
                  label: 'Filter easily by age, breed & size',
                ),
                const SizedBox(height: 10),
                const _FeatureRow(
                  icon: Icons.devices_rounded,
                  label: 'Consistent experience on Android & Chrome',
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: isWide ? 240 : double.infinity,
                  child: FilledButton.icon(
                    onPressed: onGetStarted,
                    icon: const Icon(Icons.arrow_forward_rounded),
                    label: const Text('Explore Dogs'),
                  ),
                ),
                if (onLogin != null || onRegister != null) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      if (onLogin != null)
                        OutlinedButton.icon(
                          onPressed: onLogin,
                          icon: const Icon(Icons.login_rounded, size: 18),
                          label: const Text('Login'),
                        ),
                      if (onRegister != null)
                        TextButton.icon(
                          onPressed: onRegister,
                          icon: const Icon(Icons.person_add_outlined, size: 18),
                          label: const Text('Register'),
                        ),
                    ],
                  ),
                ],
              ],
            );

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1040),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: isWide
                      ? Row(
                          children: [
                            Expanded(child: heroVisual),
                            const SizedBox(width: 48),
                            Expanded(child: copySection),
                          ],
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(flex: 4, child: SizedBox(width: double.infinity, child: heroVisual)),
                            const SizedBox(height: 28),
                            Expanded(flex: 5, child: SingleChildScrollView(child: copySection)),
                          ],
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, size: 20, color: scheme.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
      ],
    );
  }
}
