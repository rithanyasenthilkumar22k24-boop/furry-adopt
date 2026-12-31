import 'package:material_ui/material_ui.dart';

import '../models/dog.dart';
import '../services/dog_service.dart';
import '../widgets/dog_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _filters = ['All', 'Puppy', 'Small', 'Medium', 'Large'];

  final TextEditingController _searchController = TextEditingController();
  List<Dog> _dogs = [];
  bool _isLoading = true;
  String? _loadError;
  String _selectedFilter = 'All';
  String _query = '';

  @override
  void initState() {
    super.initState();
    _loadDogs();
  }

  Future<void> _loadDogs() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });
    try {
      final dogs = await DogService.instance.fetchDogs();
      if (!mounted) return;
      setState(() {
        _dogs = List<Dog>.of(dogs);
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loadError = 'Could not load dog listings. Please try again.';
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Dog> get _filteredDogs {
    return _dogs.where((dog) {
      final matchesFilter = _selectedFilter == 'All' || dog.size == _selectedFilter;
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          dog.name.toLowerCase().contains(q) ||
          dog.breed.toLowerCase().contains(q) ||
          dog.location.toLowerCase().contains(q);
      return matchesFilter && matchesQuery;
    }).toList();
  }

  void _toggleFavorite(String id) {
    setState(() {
      _dogs = _dogs.map((dog) {
        return dog.id == id ? dog.copyWith(isFavorite: !dog.isFavorite) : dog;
      }).toList();
    });
  }

  void _showDogPreview(Dog dog) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        final theme = Theme.of(context);
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${dog.name} — ${dog.breed}',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(
                '${dog.age} • ${dog.gender} • ${dog.size} • ${dog.location} • ${dog.isAvailable ? 'Available' : 'Adopted'}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 14),
              Text(dog.description, style: theme.textTheme.bodyLarge),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: dog.isAvailable ? () => Navigator.of(context).pop() : null,
                  icon: const Icon(Icons.pets_rounded),
                  label: Text(
                    dog.isAvailable ? 'Request to Adopt ${dog.name}' : 'Already Adopted',
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final filtered = _filteredDogs;

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final crossAxisCount = width >= 1100
              ? 4
              : width >= 820
                  ? 3
                  : width >= 540
                      ? 2
                      : 1;

          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: scheme.primaryContainer,
                            child: Icon(Icons.pets_rounded, color: scheme.primary),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'FurryAdopt',
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  'Find a loyal companion near you',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: _loadDogs,
                            icon: const Icon(Icons.refresh_rounded),
                            tooltip: 'Refresh listings',
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      TextField(
                        controller: _searchController,
                        onChanged: (value) => setState(() => _query = value),
                        decoration: InputDecoration(
                          hintText: 'Search by name, breed or city...',
                          prefixIcon: const Icon(Icons.search_rounded),
                          suffixIcon: _query.isEmpty
                              ? null
                              : IconButton(
                                  icon: const Icon(Icons.close_rounded),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() => _query = '');
                                  },
                                ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        height: 40,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _filters.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final filter = _filters[index];
                            final selected = _selectedFilter == filter;
                            return ChoiceChip(
                              label: Text(filter),
                              selected: selected,
                              onSelected: (_) => setState(() => _selectedFilter = filter),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Available Dogs (${filtered.length})',
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
              if (_isLoading)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (_loadError != null)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.error_outline_rounded, size: 48, color: scheme.error),
                        const SizedBox(height: 10),
                        Text(_loadError!),
                        const SizedBox(height: 12),
                        FilledButton(onPressed: _loadDogs, child: const Text('Retry')),
                      ],
                    ),
                  ),
                )
              else if (filtered.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.pets_outlined, size: 48, color: Colors.black38),
                        SizedBox(height: 10),
                        Text('No dogs match your search yet.'),
                      ],
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: crossAxisCount == 1 ? 1.35 : 0.92,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final dog = filtered[index];
                        return DogCard(
                          dog: dog,
                          onToggleFavorite: () => _toggleFavorite(dog.id),
                          onTap: () => _showDogPreview(dog),
                        );
                      },
                      childCount: filtered.length,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
