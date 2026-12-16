import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/character_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/character_card.dart';
import 'detail_screen.dart';

class SearchSettingsScreen extends StatefulWidget {
  static const String routeName = '/search-settings';

  const SearchSettingsScreen({super.key});

  @override
  State<SearchSettingsScreen> createState() => _SearchSettingsScreenState();
}

class _SearchSettingsScreenState extends State<SearchSettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  String _selectedStatus = 'All';

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submitSearch() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<CharacterProvider>().searchCharacters(
            _nameController.text,
            _selectedStatus,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final charProvider = context.watch<CharacterProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Búsqueda y Ajustes')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: SwitchListTile(
              title: const Text('Modo Oscuro Persistente'),
              subtitle: const Text('Se conserva al cerrar y reabrir la app'),
              secondary: Icon(
                themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
              ),
              value: themeProvider.isDarkMode,
              onChanged: themeProvider.toggleTheme,
            ),
          ),
          const SizedBox(height: 16),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Nombre del personaje',
                    hintText: 'Ej. Rick, Morty, Summer',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.search),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'El campo de búsqueda es obligatorio';
                    }
                    if (value.trim().length < 2) {
                      return 'Ingresa al menos 2 caracteres';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _selectedStatus,
                  decoration: const InputDecoration(
                    labelText: 'Estado',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'All', child: Text('Todos')),
                    DropdownMenuItem(value: 'Alive', child: Text('Alive')),
                    DropdownMenuItem(value: 'Dead', child: Text('Dead')),
                    DropdownMenuItem(value: 'unknown', child: Text('Unknown')),
                  ],
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedStatus = val);
                  },
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: charProvider.isSearching ? null : _submitSearch,
                  icon: const Icon(Icons.filter_alt),
                  label: const Text('Buscar Personajes'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (charProvider.isSearching)
            const Center(child: CircularProgressIndicator())
          else if (charProvider.searchErrorMessage != null)
            Text(
              charProvider.searchErrorMessage!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            )
          else
            ...charProvider.searchResults.map(
              (c) => CharacterCard(
                character: c,
                isFavorite: charProvider.isFavorite(c.id),
                onFavoriteToggle: () => charProvider.toggleFavorite(c.id),
                onTap: () => Navigator.pushNamed(
                  context,
                  DetailScreen.routeName,
                  arguments: c,
                ),
              ),
            ),
        ],
      ),
    );
  }
}