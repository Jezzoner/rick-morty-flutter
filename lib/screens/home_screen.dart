import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/character_provider.dart';
import '../widgets/character_card.dart';
import '../widgets/error_retry_widget.dart';
import 'detail_screen.dart';
import 'search_settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CharacterProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rick & Morty Explorer'),
        actions: [
          IconButton(
            tooltip: 'Buscar y Ajustes',
            icon: const Icon(Icons.tune_rounded),
            onPressed: () {
              Navigator.pushNamed(context, SearchSettingsScreen.routeName);
            },
          ),
        ],
      ),
      body: _buildBody(context, provider),
    );
  }

  Widget _buildBody(BuildContext context, CharacterProvider provider) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.errorMessage != null) {
      return ErrorRetryWidget(
        message: provider.errorMessage!,
        onRetry: provider.fetchInitialCharacters,
      );
    }

    if (provider.characters.isEmpty) {
      return const Center(child: Text('No se encontraron personajes.'));
    }

    return RefreshIndicator(
      onRefresh: provider.fetchInitialCharacters,
      child: ListView.builder(
        itemCount: provider.characters.length,
        itemBuilder: (context, index) {
          final character = provider.characters[index];
          return CharacterCard(
            character: character,
            isFavorite: provider.isFavorite(character.id),
            onFavoriteToggle: () => provider.toggleFavorite(character.id),
            onTap: () {
              Navigator.pushNamed(
                context,
                DetailScreen.routeName,
                arguments: character,
              );
            },
          );
        },
      ),
    );
  }
}