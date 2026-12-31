import 'package:material_ui/material_ui.dart';

import '../services/adoption_service.dart';
import 'adoption_application_screen.dart';

class AdoptionRequestsScreen extends StatefulWidget {
  const AdoptionRequestsScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  State<AdoptionRequestsScreen> createState() => _AdoptionRequestsScreenState();
}

class _AdoptionRequestsScreenState extends State<AdoptionRequestsScreen> {
  static const _statuses = ['All', 'Pending', 'Approved', 'Rejected'];
  String _selectedStatus = 'All';

  Color _statusColor(String status, ColorScheme scheme) {
    switch (status) {
      case 'Approved':
        return Colors.green.withValues(alpha: 0.16);
      case 'Rejected':
        return scheme.errorContainer;
      default:
        return scheme.secondaryContainer;
    }
  }

  Color _statusTextColor(String status, ColorScheme scheme) {
    switch (status) {
      case 'Approved':
        return Colors.green.shade800;
      case 'Rejected':
        return scheme.onErrorContainer;
      default:
        return scheme.onSecondaryContainer;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final service = AdoptionService.instance;

    final body = ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final requests = _selectedStatus == 'All'
            ? service.applications
            : service.applications.where((r) => r.status == _selectedStatus).toList();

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
                        'Track request IDs, statuses and history.',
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
            const SizedBox(height: 14),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _statuses.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final status = _statuses[index];
                  return ChoiceChip(
                    label: Text(status),
                    selected: _selectedStatus == status,
                    onSelected: (_) => setState(() => _selectedStatus = status),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            if (requests.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Center(child: Text('No requests match this status.')),
              )
            else
              ...requests.map(
                (req) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    leading: CircleAvatar(
                      backgroundColor: scheme.primaryContainer,
                      child: Icon(Icons.pets_rounded, color: scheme.primary),
                    ),
                    title: Text(
                      '${req.dogName} (${req.dogBreed})',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      'ID: ${req.id} • ${req.applicantName}\n${req.livingEnvironment}',
                    ),
                    isThreeLine: true,
                    trailing: Chip(
                      label: Text(req.status),
                      backgroundColor: _statusColor(req.status, scheme),
                      labelStyle: TextStyle(
                        color: _statusTextColor(req.status, scheme),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );

    if (widget.showAppBar) {
      return Scaffold(
        appBar: AppBar(title: const Text('Adoption Requests')),
        body: body,
      );
    }
    return SafeArea(child: body);
  }
}
