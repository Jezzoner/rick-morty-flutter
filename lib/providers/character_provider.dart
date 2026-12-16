import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/character.dart';
import '../services/api_service.dart';

class CharacterProvider extends ChangeNotifier {
  static const String _favoritesKey = 'favorite_character_ids';
  final ApiService _apiService = ApiService();

  List<Character> _characters = [];
  List<Character> _searchResults = [];
  Set<int> _favoriteIds = {};
  bool _isLoading = false;
  bool _isSearching = false;
  String? _errorMessage;
  String? _searchErrorMessage;

  List<Character> get characters => _characters;
  List<Character> get searchResults => _searchResults;
  Set<int> get favoriteIds => _favoriteIds;
  bool get isLoading => _isLoading;
  bool get isSearching => _isSearching;
  String? get errorMessage => _errorMessage;
  String? get searchErrorMessage => _searchErrorMessage;

  List<Character> get favoriteCharacters =>
      _characters.where((c) => _favoriteIds.contains(c.id)).toList();

  CharacterProvider() {
    _loadFavorites();
    fetchInitialCharacters();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_favoritesKey) ?? [];
    _favoriteIds = saved.map(int.parse).toSet();
    notifyListeners();
  }

  Future<void> toggleFavorite(int characterId) async {
    if (_favoriteIds.contains(characterId)) {
      _favoriteIds.remove(characterId);
    } else {
      _favoriteIds.add(characterId);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _favoritesKey,
      _favoriteIds.map((id) => id.toString()).toList(),
    );
  }

  bool isFavorite(int characterId) => _favoriteIds.contains(characterId);

  Future<void> fetchInitialCharacters() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _characters = await _apiService.fetchCharacters();
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchCharacters(String name, String status) async {
    _isSearching = true;
    _searchErrorMessage = null;
    notifyListeners();

    try {
      _searchResults = await _apiService.fetchCharacters(
        name: name,
        status: status,
      );
    } catch (e) {
      _searchErrorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isSearching = false;
      notifyListeners();
    }
  }
}