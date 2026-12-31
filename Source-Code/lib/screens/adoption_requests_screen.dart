import 'package:material_ui/material_ui.dart';

import '../services/adoption_service.dart';
import 'adoption_application_screen.dart';

class AdoptionRequestsScreen extends StatelessWidget {
  const AdoptionRequestsScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final service = AdoptionService.instance;

    final body = ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final requests = service.applications;

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Adoption Requests',
                        style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Track submitted adoption applications.',
                        style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                FilledButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const AdoptionApplicationScreen()),
                  ),
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Apply'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (requests.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Center(child: Text('No adoption requests submitted yet.')),
              )
            else
              ...requests.map(
                (req) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: CircleAvatar(
                      backgroundColor: scheme.primaryContainer,
                      child: Icon(Icons.pets_rounded, color: scheme.primary),
                    ),
                    title: Text(
                      '${req.dogName} (${req.dogBreed})',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text('${req.applicantName} • ${req.livingEnvironment}'),
                    trailing: Chip(
                      label: Text(req.status),
                      backgroundColor: scheme.secondaryContainer,
                      labelStyle: TextStyle(color: scheme.onSecondaryContainer, fontSize: 12),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );

    if (showAppBar) {
      return Scaffold(
        appBar: AppBar(title: const Text('Adoption Requests')),
        body: body,
      );
    }
    return SafeArea(child: body);
  }
}
