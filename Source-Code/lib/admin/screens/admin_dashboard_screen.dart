import 'package:material_ui/material_ui.dart';

import '../../models/dog.dart';
import '../../services/adoption_service.dart';
import '../../services/dog_service.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final _pinController = TextEditingController();
  bool _isVerifiedAdmin = false;
  String? _authError;

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _verifyAdmin() {
    if (_pinController.text.trim() == 'admin123') {
      setState(() {
        _isVerifiedAdmin = true;
        _authError = null;
      });
    } else {
      setState(() => _authError = 'Invalid admin passcode. (Demo: admin123)');
    }
  }

  Future<void> _showDogForm({Dog? existing}) async {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final breedCtrl = TextEditingController(text: existing?.breed ?? '');
    final ageCtrl = TextEditingController(text: existing?.age ?? '');
    final locationCtrl = TextEditingController(text: existing?.location ?? '');
    final imageCtrl = TextEditingController(text: existing?.imageUrl ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    String gender = existing?.gender ?? 'Male';
    String size = existing?.size ?? 'Medium';

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(existing == null ? 'Add Dog' : 'Edit ${existing.name}'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name')),
              const SizedBox(height: 8),
              TextField(controller: breedCtrl, decoration: const InputDecoration(labelText: 'Breed')),
              const SizedBox(height: 8),
              TextField(controller: ageCtrl, decoration: const InputDecoration(labelText: 'Age')),
              const SizedBox(height: 8),
              TextField(controller: locationCtrl, decoration: const InputDecoration(labelText: 'Location')),
              const SizedBox(height: 8),
              TextField(
                controller: imageCtrl,
                decoration: const InputDecoration(labelText: 'Image URL (optional)'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: descCtrl,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Save')),
        ],
      ),
    );

    if (saved == true && nameCtrl.text.trim().isNotEmpty) {
      final dog = Dog(
        id: existing?.id ?? 'dog-${DateTime.now().millisecondsSinceEpoch}',
        name: nameCtrl.text.trim(),
        breed: breedCtrl.text.trim().isEmpty ? 'Mixed' : breedCtrl.text.trim(),
        age: ageCtrl.text.trim().isEmpty ? '1 yr' : ageCtrl.text.trim(),
        gender: gender,
        size: size,
        location: locationCtrl.text.trim().isEmpty ? 'Coimbatore' : locationCtrl.text.trim(),
        description: descCtrl.text.trim().isEmpty ? 'Friendly dog looking for a home.' : descCtrl.text.trim(),
        isVaccinated: existing?.isVaccinated ?? true,
        accentColor: existing?.accentColor ?? const Color(0xFFE07A5F),
        imageUrl: imageCtrl.text.trim().isEmpty ? null : imageCtrl.text.trim(),
        isAvailable: existing?.isAvailable ?? true,
      );
      if (existing == null) {
        DogService.instance.addDog(dog);
      } else {
        DogService.instance.updateDog(dog);
      }
    }

    nameCtrl.dispose();
    breedCtrl.dispose();
    ageCtrl.dispose();
    locationCtrl.dispose();
    imageCtrl.dispose();
    descCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    if (!_isVerifiedAdmin) {
      return Scaffold(
        appBar: AppBar(title: const Text('Admin Verification')),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.admin_panel_settings_rounded, size: 64, color: scheme.primary),
                  const SizedBox(height: 12),
                  Text(
                    'Administrator Access',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Verify your admin role to manage dogs and adoption requests.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _pinController,
                    obscureText: true,
                    onSubmitted: (_) => _verifyAdmin(),
                    decoration: InputDecoration(
                      labelText: 'Admin Passcode',
                      errorText: _authError,
                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(onPressed: _verifyAdmin, child: const Text('Unlock Dashboard')),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Admin Dashboard'),
          actions: [
            IconButton(
              onPressed: () => setState(() => _isVerifiedAdmin = false),
              icon: const Icon(Icons.lock_outline_rounded),
              tooltip: 'Lock Admin',
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.pets_rounded), text: 'Dogs'),
              Tab(icon: Icon(Icons.assignment_outlined), text: 'Requests'),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showDogForm(),
          icon: const Icon(Icons.add_rounded),
          label: const Text('Add Dog'),
        ),
        body: ListenableBuilder(
          listenable: Listenable.merge([DogService.instance, AdoptionService.instance]),
          builder: (context, _) {
            final dogs = DogService.instance.dogs;
            final requests = AdoptionService.instance.applications;
            final pendingCount = requests.where((r) => r.status == 'Pending').length;
            final approvedCount = requests.where((r) => r.status == 'Approved').length;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _StatCard(label: 'Dogs', value: '${dogs.length}', color: scheme.primary),
                      _StatCard(label: 'Available', value: '${dogs.where((d) => d.isAvailable).length}', color: Colors.green),
                      _StatCard(label: 'Pending', value: '$pendingCount', color: Colors.orange),
                      _StatCard(label: 'Approved', value: '$approvedCount', color: scheme.secondary),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                        itemCount: dogs.length,
                        itemBuilder: (context, index) {
                          final dog = dogs[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: dog.accentColor,
                                child: const Icon(Icons.pets_rounded, color: Colors.white),
                              ),
                              title: Text(dog.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                              subtitle: Text('${dog.breed} • ${dog.isAvailable ? 'Available' : 'Adopted'}'),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      dog.isAvailable ? Icons.check_circle_outline : Icons.block_rounded,
                                    ),
                                    tooltip: 'Toggle Availability',
                                    onPressed: () => DogService.instance.toggleAvailability(dog.id),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.edit_outlined),
                                    tooltip: 'Edit',
                                    onPressed: () => _showDogForm(existing: dog),
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.delete_outline, color: scheme.error),
                                    tooltip: 'Remove',
                                    onPressed: () => DogService.instance.removeDog(dog.id),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                        itemCount: requests.length,
                        itemBuilder: (context, index) {
                          final req = requests[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              title: Text('${req.dogName} • ${req.applicantName}'),
                              subtitle: Text('ID: ${req.id} • Status: ${req.status}'),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.check_rounded, color: Colors.green),
                                    tooltip: 'Approve',
                                    onPressed: () => AdoptionService.instance.updateStatus(req.id, 'Approved'),
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.close_rounded, color: scheme.error),
                                    tooltip: 'Reject',
                                    onPressed: () => AdoptionService.instance.updateStatus(req.id, 'Rejected'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 82,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Column(
            children: [
              Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: color)),
              Text(label, style: const TextStyle(fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }
}
