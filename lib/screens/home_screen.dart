import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/country_provider.dart';
import '../theme/theme_provider.dart';
import '../theme/background_color_provider.dart';
import '../widgets/country_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    final provider = context.watch<CountryProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Country Explorer'),
        actions: [
          IconButton(
            tooltip: theme.isDark ? 'Light mode' : 'Dark mode',
            icon: Icon(theme.isDark ? Icons.wb_sunny : Icons.dark_mode),
            onPressed: () => theme.toggle(),
          ),
          IconButton(
            tooltip: 'Changer couleur',
            icon: const Icon(Icons.color_lens),
            onPressed: () => context.read<BackgroundColorProvider>().cycle(),
          ),
          PopupMenuButton<SortMode>(
            initialValue: provider.sortMode,
            onSelected: provider.setSortMode,
            itemBuilder: (context) => const [
              PopupMenuItem(
                  value: SortMode.nameAsc, child: Text('Sort by name')),
              PopupMenuItem(
                  value: SortMode.populationAsc, child: Text('Population ↑')),
              PopupMenuItem(
                  value: SortMode.populationDesc, child: Text('Population ↓')),
              PopupMenuItem(
                  value: SortMode.favoritesOnly, child: Text('Favorites')),
            ],
            icon: const Icon(Icons.sort),
            tooltip: 'Sort options',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search countries',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: provider.setQuery,
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: provider.refresh,
              child: _buildContent(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final provider = context.watch<CountryProvider>();

    if (provider.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48),
              const SizedBox(height: 12),
              Text(
                'Oops! ${provider.error}',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: provider.fetchCountries,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final items = provider.countries;
    if (items.isEmpty) {
      return const Center(child: Text('No countries found'));
    }

    final crossAxisCount = MediaQuery.of(context).size.width > 800 ? 5 : 2;
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => CountryCard(country: items[index]),
    );
  }
}
