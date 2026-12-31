import 'package:material_ui/material_ui.dart';

import '../models/dog.dart';
import '../widgets/dog_card.dart';

class ExploreDogsScreen extends StatefulWidget {
  const ExploreDogsScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  State<ExploreDogsScreen> createState() => _ExploreDogsScreenState();
}

class _ExploreDogsScreenState extends State<ExploreDogsScreen> {
  static const _cities = ['All Cities', 'Coimbatore', 'Chennai', 'Bengaluru', 'Kochi', 'Hyderabad', 'Mysuru'];
  List<Dog> _dogs = List<Dog>.of(sampleDogs);
  String _selectedCity = 'All Cities';

  List<Dog> get _filtered {
    if (_selectedCity == 'All Cities') return _dogs;
    return _dogs.where((d) => d.location == _selectedCity).toList();
  }

  void _toggleFavorite(String id) {
    setState(() {
      _dogs = _dogs.map((d) => d.id == id ? d.copyWith(isFavorite: !d.isFavorite) : d).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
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
                  child: SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _cities.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final city = _cities[index];
                        return ChoiceChip(
                          label: Text(city),
                          selected: _selectedCity == city,
                          onSelected: (_) => setState(() => _selectedCity = city),
                        );
                      },
                    ),
                  ),
                ),
              ),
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
                      final dog = _filtered[index];
                      return DogCard(
                        dog: dog,
                        onToggleFavorite: () => _toggleFavorite(dog.id),
                      );
                    },
                    childCount: _filtered.length,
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
