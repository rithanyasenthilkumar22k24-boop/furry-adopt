import 'package:material_ui/material_ui.dart';

import '../models/dog.dart';
import '../widgets/dog_card.dart';
import 'dog_details_screen.dart';

class ExploreDogsScreen extends StatefulWidget {
  const ExploreDogsScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  State<ExploreDogsScreen> createState() => _ExploreDogsScreenState();
}

class _ExploreDogsScreenState extends State<ExploreDogsScreen> {
  final _searchController = TextEditingController();
  List<Dog> _dogs = List<Dog>.of(sampleDogs);

  String _query = '';
  String _selectedAge = 'All';
  String _selectedGender = 'All';
  String _selectedBreed = 'All';
  String _selectedAvailability = 'All';

  static const _ageOptions = ['All', 'Puppy (< 1 yr)', 'Young (1-2 yrs)', 'Adult (2+ yrs)'];
  static const _genderOptions = ['All', 'Male', 'Female'];
  static const _availabilityOptions = ['All', 'Available', 'Adopted'];

  List<String> get _breedOptions {
    final breeds = _dogs.map((d) => d.breed).toSet().toList()..sort();
    return ['All', ...breeds];
  }

  bool get _hasActiveFilters =>
      _query.trim().isNotEmpty ||
      _selectedAge != 'All' ||
      _selectedGender != 'All' ||
      _selectedBreed != 'All' ||
      _selectedAvailability != 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    setState(() {
      _searchController.clear();
      _query = '';
      _selectedAge = 'All';
      _selectedGender = 'All';
      _selectedBreed = 'All';
      _selectedAvailability = 'All';
    });
  }

  bool _matchesAge(Dog dog) {
    if (_selectedAge == 'All') return true;
    final lower = dog.age.toLowerCase();
    final isPuppy = lower.contains('mo');
    if (_selectedAge == 'Puppy (< 1 yr)') return isPuppy;
    if (isPuppy) return false;
    final match = RegExp(r'[\d.]+').firstMatch(lower);
    final years = double.tryParse(match?.group(0) ?? '0') ?? 0;
    if (_selectedAge == 'Young (1-2 yrs)') return years <= 2.0;
    return years > 2.0;
  }

  List<Dog> get _filtered {
    final q = _query.trim().toLowerCase();
    return _dogs.where((d) {
      final matchesQuery = q.isEmpty ||
          d.name.toLowerCase().contains(q) ||
          d.breed.toLowerCase().contains(q) ||
          d.location.toLowerCase().contains(q);
      final matchesGender = _selectedGender == 'All' || d.gender == _selectedGender;
      final matchesBreed = _selectedBreed == 'All' || d.breed == _selectedBreed;
      final matchesAvailability = _selectedAvailability == 'All' ||
          (_selectedAvailability == 'Available' && d.isAvailable) ||
          (_selectedAvailability == 'Adopted' && !d.isAvailable);
      return matchesQuery && matchesGender && matchesBreed && matchesAvailability && _matchesAge(d);
    }).toList();
  }

  void _toggleFavorite(String id) {
    setState(() {
      _dogs = _dogs.map((d) => d.id == id ? d.copyWith(isFavorite: !d.isFavorite) : d).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final filtered = _filtered;

    final content = SafeArea(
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
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: _searchController,
                        onChanged: (value) => setState(() => _query = value),
                        decoration: InputDecoration(
                          hintText: 'Search by name, breed or location...',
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
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _FilterDropdown(
                            label: 'Age',
                            value: _selectedAge,
                            items: _ageOptions,
                            onChanged: (v) => setState(() => _selectedAge = v ?? 'All'),
                          ),
                          _FilterDropdown(
                            label: 'Gender',
                            value: _selectedGender,
                            items: _genderOptions,
                            onChanged: (v) => setState(() => _selectedGender = v ?? 'All'),
                          ),
                          _FilterDropdown(
                            label: 'Breed',
                            value: _selectedBreed,
                            items: _breedOptions,
                            onChanged: (v) => setState(() => _selectedBreed = v ?? 'All'),
                          ),
                          _FilterDropdown(
                            label: 'Status',
                            value: _selectedAvailability,
                            items: _availabilityOptions,
                            onChanged: (v) => setState(() => _selectedAvailability = v ?? 'All'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${filtered.length} dog${filtered.length == 1 ? '' : 's'} found',
                              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                          if (_hasActiveFilters)
                            TextButton.icon(
                              onPressed: _clearFilters,
                              icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
                              label: const Text('Clear Filters'),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (filtered.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.search_off_rounded, size: 56, color: scheme.primary),
                          const SizedBox(height: 12),
                          Text(
                            'No matching dogs found',
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Try adjusting your search term or clearing active filters.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 16),
                          OutlinedButton.icon(
                            onPressed: _clearFilters,
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('Clear Filters'),
                          ),
                        ],
                      ),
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
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => DogDetailsScreen(
                                dog: dog,
                                onToggleFavorite: _toggleFavorite,
                              ),
                            ),
                          ),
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

    if (widget.showAppBar) {
      return Scaffold(
        appBar: AppBar(title: const Text('Explore Dogs')),
        body: content,
      );
    }
    return content;
  }
}

class _FilterDropdown extends StatelessWidget {
  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 155,
      child: DropdownButtonFormField<String>(
        initialValue: value,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: label,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
        items: items
            .map(
              (item) => DropdownMenuItem<String>(
                value: item,
                child: Text(item, overflow: TextOverflow.ellipsis),
              ),
            )
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}
