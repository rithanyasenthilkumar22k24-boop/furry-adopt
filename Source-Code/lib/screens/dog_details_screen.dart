import 'package:material_ui/material_ui.dart';

import '../models/dog.dart';

class DogDetailsScreen extends StatefulWidget {
  const DogDetailsScreen({
    super.key,
    required this.dog,
    required this.onToggleFavorite,
  });

  final Dog dog;
  final ValueChanged<String> onToggleFavorite;

  @override
  State<DogDetailsScreen> createState() => _DogDetailsScreenState();
}

class _DogDetailsScreenState extends State<DogDetailsScreen> {
  final _pageController = PageController();
  int _currentSlide = 0;
  late bool _isFavorite;
  bool _adoptionRequested = false;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.dog.isFavorite;
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _toggleFavorite() {
    setState(() => _isFavorite = !_isFavorite);
    widget.onToggleFavorite(widget.dog.id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isFavorite
              ? '${widget.dog.name} added to Favorites'
              : '${widget.dog.name} removed from Favorites',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _adoptNow() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Adopt ${widget.dog.name}?'),
        content: Text(
          'Your adoption request for ${widget.dog.name} (${widget.dog.breed}) will be sent to the shelter in ${widget.dog.location}.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Confirm Request'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _adoptionRequested = true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Adoption request submitted for ${widget.dog.name}!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final dog = widget.dog;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final slides = (dog.imageUrl != null && dog.imageUrl!.isNotEmpty)
        ? <String>[dog.imageUrl!, dog.imageUrl!, dog.imageUrl!]
        : const <String>['Profile Photo', 'Playtime View', 'Health Check View'];

    return Scaffold(
      appBar: AppBar(
        title: Text(dog.name),
        actions: [
          IconButton(
            onPressed: _toggleFavorite,
            icon: Icon(
              _isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: _isFavorite ? Colors.redAccent : null,
            ),
            tooltip: _isFavorite ? 'Remove from Favorites' : 'Add to Favorites',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          SizedBox(
            height: 280,
            child: Stack(
              children: [
                PageView.builder(
                  controller: _pageController,
                  itemCount: slides.length,
                  onPageChanged: (index) => setState(() => _currentSlide = index),
                  itemBuilder: (context, index) {
                    final hasUrl = dog.imageUrl != null && dog.imageUrl!.isNotEmpty;
                    return Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            dog.accentColor.withValues(alpha: 0.9 - index * 0.1),
                            dog.accentColor.withValues(alpha: 0.6),
                          ],
                        ),
                      ),
                      child: hasUrl
                          ? Image.network(
                              slides[index],
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => _PlaceholderSlide(label: slides[index]),
                            )
                          : _PlaceholderSlide(label: slides[index]),
                    );
                  },
                ),
                Positioned(
                  bottom: 14,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      slides.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _currentSlide == index ? 20 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _currentSlide == index ? Colors.white : Colors.white54,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        dog.name,
                        style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    Chip(
                      label: Text(dog.isAvailable ? 'Available' : 'Adopted'),
                      backgroundColor: dog.isAvailable
                          ? Colors.green.withValues(alpha: 0.15)
                          : scheme.surfaceContainerHighest,
                      labelStyle: TextStyle(
                        color: dog.isAvailable ? Colors.green.shade800 : scheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${dog.breed} • ${dog.location}',
                  style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _InfoPill(label: 'Age', value: dog.age),
                    _InfoPill(label: 'Gender', value: dog.gender),
                    _InfoPill(label: 'Size', value: dog.size),
                    _InfoPill(
                      label: 'Vaccinated',
                      value: dog.isVaccinated ? 'Yes' : 'Pending',
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'About ${dog.name}',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Text(
                  dog.description,
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                ),
                const SizedBox(height: 20),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.vaccines_outlined, color: scheme.primary),
                        title: const Text('Vaccination Information'),
                        subtitle: Text(
                          dog.isVaccinated
                              ? 'Up-to-date on rabies and core puppy vaccines.'
                              : 'Initial vaccination schedule pending.',
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: Icon(Icons.health_and_safety_outlined, color: scheme.primary),
                        title: const Text('Health Information'),
                        subtitle: const Text(
                          'Vet-checked, dewormed, and cleared for adoption.',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Row(
            children: [
              OutlinedButton.icon(
                onPressed: _toggleFavorite,
                icon: Icon(
                  _isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: _isFavorite ? Colors.redAccent : null,
                ),
                label: Text(_isFavorite ? 'Saved' : 'Favorite'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: (!dog.isAvailable || _adoptionRequested) ? null : _adoptNow,
                  icon: const Icon(Icons.pets_rounded),
                  label: Text(
                    _adoptionRequested
                        ? 'Request Sent'
                        : dog.isAvailable
                            ? 'Adopt Now'
                            : 'Adopted',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlaceholderSlide extends StatelessWidget {
  const _PlaceholderSlide({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.pets_rounded, size: 84, color: Colors.white),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant)),
          Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
