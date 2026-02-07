import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/models/mini_game.dart';
import '../../providers/pet_state_provider.dart';
import 'reaction_game.dart';

class GameSelectionScreen extends ConsumerWidget {
  const GameSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final petState = ref.watch(petStateProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini-Games'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Casual Games Section
          Text(
            'Casual Games',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          ...MiniGames.casualGames.map((game) => _GameCard(
                game: game,
                currentEnergy: petState?.energy ?? 0,
                onPlay: () => _playGame(context, ref, game),
              )),
          const SizedBox(height: 24),
          
          // Training Games Section
          Text(
            'Training Games',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          ...MiniGames.trainingGames.map((game) => _GameCard(
                game: game,
                currentEnergy: petState?.energy ?? 0,
                onPlay: () => _playGame(context, ref, game),
              )),
        ],
      ),
    );
  }

  void _playGame(BuildContext context, WidgetRef ref, MiniGame game) async {
    final petNotifier = ref.read(currentPetProvider.notifier);
    
    // Check if pet has enough energy
    final hasEnergy = await petNotifier.deductEnergy(game.energyCost);
    if (!hasEnergy) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Not enough energy to play this game!'),
        ),
      );
      return;
    }

    // Navigate to game screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          // For now, only reaction game is implemented
          if (game.id == 'reaction') {
            return ReactionGameScreen(game: game);
          }
          // Placeholder for other games
          return Scaffold(
            appBar: AppBar(title: Text(game.name)),
            body: Center(
              child: Text('${game.name} - Coming Soon!'),
            ),
          );
        },
      ),
    );
  }
}

class _GameCard extends StatelessWidget {
  final MiniGame game;
  final int currentEnergy;
  final VoidCallback onPlay;

  const _GameCard({
    required this.game,
    required this.currentEnergy,
    required this.onPlay,
  });

  Color _getDifficultyColor() {
    switch (game.difficultyLevel) {
      case GameDifficulty.easy:
        return Colors.green;
      case GameDifficulty.medium:
        return Colors.orange;
      case GameDifficulty.hard:
        return Colors.red;
      case GameDifficulty.expert:
        return Colors.purple;
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasEnoughEnergy = currentEnergy >= game.energyCost;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: InkWell(
        onTap: hasEnoughEnergy ? onPlay : null,
        borderRadius: BorderRadius.circular(12),
        child: Opacity(
          opacity: hasEnoughEnergy ? 1.0 : 0.5,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.sports_esports,
                      size: 32,
                      color: _getDifficultyColor(),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            game.name,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          Text(
                            game.description,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Colors.grey,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(
                      label: Text(
                        game.difficultyLevel.name.toUpperCase(),
                        style: const TextStyle(fontSize: 10),
                      ),
                      backgroundColor: _getDifficultyColor().withOpacity(0.2),
                      padding: EdgeInsets.zero,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    Chip(
                      avatar: const Icon(Icons.bolt, size: 16),
                      label: Text(
                        '${game.energyCost} Energy',
                        style: const TextStyle(fontSize: 10),
                      ),
                      padding: EdgeInsets.zero,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    Chip(
                      avatar: const Icon(Icons.timer, size: 16),
                      label: Text(
                        '${game.durationSeconds}s',
                        style: const TextStyle(fontSize: 10),
                      ),
                      padding: EdgeInsets.zero,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ],
                ),
                if (!hasEnoughEnergy)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      'Not enough energy!',
                      style: TextStyle(
                        color: Colors.red.shade700,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
