import 'package:material_ui/material_ui.dart';

class AdoptionRequestsScreen extends StatelessWidget {
  const AdoptionRequestsScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  static const _sampleRequests = [
    (dog: 'Milo', breed: 'Golden Retriever', status: 'Pending', date: 'Today'),
    (dog: 'Bella', breed: 'Beagle', status: 'Under Review', date: 'Yesterday'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final body = ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Adoption Requests',
          style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 6),
        Text(
          'Track the status of your adoption applications.',
          style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 20),
        ..._sampleRequests.map(
          (req) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: scheme.primaryContainer,
                child: Icon(Icons.pets_rounded, color: scheme.primary),
              ),
              title: Text(req.dog, style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text('${req.breed} • Submitted ${req.date}'),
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

    if (showAppBar) {
      return Scaffold(
        appBar: AppBar(title: const Text('Adoption Requests')),
        body: body,
      );
    }
    return SafeArea(child: body);
  }
}
