import 'package:flutter/foundation.dart';

import '../models/country.dart';
import '../services/country_service.dart';

enum SortMode { nameAsc, populationAsc, populationDesc, favoritesOnly }

class CountryProvider extends ChangeNotifier {
  final CountryService _service = CountryService();

  List<Country> _countries = [];
  List<Country> _visible = [];
  final Set<String> _favorites = {};

  bool _loading = false;
  String? _error;
  String _query = '';
  SortMode _sort = SortMode.nameAsc;

  List<Country> get countries => _visible;
  bool get loading => _loading;
  String? get error => _error;
  String get query => _query;
  SortMode get sortMode => _sort;
  Set<String> get favorites => _favorites;

  Future<void> fetchCountries() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _countries = await _service.fetchAllCountries();
      _applyFilters();
    } catch (e) {
      _error = e.toString();
      _visible = [];
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await fetchCountries();
  }

  void setQuery(String value) {
    _query = value;
    _applyFilters();
    notifyListeners();
  }

  void setSortMode(SortMode mode) {
    _sort = mode;
    _applyFilters();
    notifyListeners();
  }

  void toggleFavorite(String code) {
    if (_favorites.contains(code)) {
      _favorites.remove(code);
    } else {
      _favorites.add(code);
    }
    // Re-apply filters to update ordering when sorting by favorites.
    _applyFilters();
    notifyListeners();
  }

  bool isFavorite(String code) => _favorites.contains(code);

  void _applyFilters() {
    final q = _query.trim().toLowerCase();
    _visible = _countries.where((c) {
      if (q.isEmpty) return true;
      return c.name.toLowerCase().contains(q) || c.capital.toLowerCase().contains(q);
    }).toList();

    switch (_sort) {
      case SortMode.nameAsc:
        _visible.sort((a, b) => a.name.compareTo(b.name));
        break;
      case SortMode.populationAsc:
        _visible.sort((a, b) => a.population.compareTo(b.population));
        break;
      case SortMode.populationDesc:
        _visible.sort((a, b) => b.population.compareTo(a.population));
        break;
      case SortMode.favoritesOnly:
        _visible = _visible.where((c) => _favorites.contains(c.code)).toList();
        _visible.sort((a, b) => a.name.compareTo(b.name));
        break;
    }
  }
}
