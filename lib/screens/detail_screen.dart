import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/country.dart';
import '../providers/country_provider.dart';

class DetailScreen extends StatefulWidget {
  final Country country;

  const DetailScreen({super.key, required this.country});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CountryProvider>();
    final isFav = provider.isFavorite(widget.country.code);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.country.name),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => provider.toggleFavorite(widget.country.code),
        icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
        label: Text(isFav ? 'Saved' : 'Save'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Hero(
            tag: 'flag_${widget.country.code}',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                widget.country.flagUrl,
                height: 180,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 180,
                  color: Colors.grey.shade300,
                  child: const Center(child: Icon(Icons.flag_outlined, size: 48)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _InfoRow(label: 'Capital', value: widget.country.capital),
          _InfoRow(label: 'Region', value: widget.country.region),
          _InfoRow(label: 'Population', value: _formatPopulation(widget.country.population)),
          const SizedBox(height: 24),
          Text(
            'About ${widget.country.name}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          const Text(
            'Explore details like capital, region and population. You can add this country to your favorites and come back later from the main screen.',
          ),
        ],
      ),
    );
  }

  String _formatPopulation(int pop) {
    if (pop >= 1000000) {
      return '${(pop / 1000000).toStringAsFixed(2)} M';
    } else if (pop >= 1000) {
      return '${(pop / 1000).toStringAsFixed(1)} K';
    }
    return pop.toString();
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(width: 110, child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600))),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}