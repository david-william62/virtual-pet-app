import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/models/mini_game.dart';
import '../../providers/pet_state_provider.dart';
import '../../providers/user_provider.dart';

class ReactionGameScreen extends ConsumerStatefulWidget {
  final MiniGame game;

  const ReactionGameScreen({
    super.key,
    required this.game,
  });

  @override
  ConsumerState<ReactionGameScreen> createState() => _ReactionGameScreenState();
}

class _ReactionGameScreenState extends ConsumerState<ReactionGameScreen> {
  final Random _random = Random();
  Timer? _gameTimer;
  Timer? _targetTimer;
  
  int _score = 0;
  int _timeRemaining = 0;
  bool _isPlaying = false;
  Offset? _targetPosition;
  bool _showTarget = false;

  @override
  void initState() {
    super.initState();
    _timeRemaining = widget.game.durationSeconds;
  }

  void _startGame() {
    setState(() {
      _isPlaying = true;
      _score = 0;
      _timeRemaining = widget.game.durationSeconds;
    });

    // Game timer
    _gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _timeRemaining--;
      });

      if (_timeRemaining <= 0) {
        _endGame();
      }
    });

    // Spawn targets
    _spawnTarget();
  }

  void _spawnTarget() {
    if (!_isPlaying) return;

    setState(() {
      _showTarget = true;
      _targetPosition = Offset(
        _random.nextDouble() * 0.8 + 0.1, // 10% to 90% of width
        _random.nextDouble() * 0.6 + 0.2, // 20% to 80% of height
      );
    });

    // Hide target after 1.5 seconds if not tapped
    _targetTimer?.cancel();
    _targetTimer = Timer(const Duration(milliseconds: 1500), () {
      if (_showTarget) {
        setState(() {
          _showTarget = false;
        });
        // Spawn next target
        Future.delayed(const Duration(milliseconds: 500), _spawnTarget);
      }
    });
  }

  void _onTargetTapped() {
    if (!_showTarget) return;

    setState(() {
      _score++;
      _showTarget = false;
    });

    // Spawn next target
    Future.delayed(const Duration(milliseconds: 300), _spawnTarget);
  }

  void _endGame() {
    _gameTimer?.cancel();
    _targetTimer?.cancel();
    
    setState(() {
      _isPlaying = false;
    });

    // Calculate performance (0.0 - 1.0)
    final maxPossibleScore = widget.game.durationSeconds * 2; // Rough estimate
    final performance = (_score / maxPossibleScore).clamp(0.0, 1.0);

    // Calculate rewards
    final coinsEarned = widget.game.calculateReward(performance);
    final happinessBonus = widget.game.calculateHappinessBonus(performance);

    // Award rewards
    ref.read(currentUserProvider.notifier).addCurrency(coinsEarned);
    ref.read(currentPetProvider.notifier).addGameRewards(
          happinessBonus: happinessBonus,
        );

    // Show results
    _showResultsDialog(coinsEarned, happinessBonus);
  }

  void _showResultsDialog(int coins, int happiness) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Game Over!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Score: $_score',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    const Icon(Icons.monetization_on, color: Colors.amber),
                    Text('+$coins'),
                  ],
                ),
                Column(
                  children: [
                    const Icon(Icons.favorite, color: Colors.pink),
                    Text('+$happiness'),
                  ],
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Return to game selection
            },
            child: const Text('Done'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              _startGame();
            },
            child: const Text('Play Again'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    _targetTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.game.name),
        actions: [
          if (_isPlaying)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.timer),
                  const SizedBox(width: 4),
                  Text('$_timeRemaining s'),
                  const SizedBox(width: 16),
                  const Icon(Icons.star),
                  const SizedBox(width: 4),
                  Text('$_score'),
                ],
              ),
            ),
        ],
      ),
      body: _isPlaying
          ? Stack(
              children: [
                // Game area
                Container(
                  color: Colors.grey.shade200,
                  child: const Center(
                    child: Text('Tap the targets!'),
                  ),
                ),
                // Target
                if (_showTarget && _targetPosition != null)
                  Positioned(
                    left: MediaQuery.of(context).size.width * _targetPosition!.dx,
                    top: MediaQuery.of(context).size.height * 0.6 * _targetPosition!.dy,
                    child: GestureDetector(
                      onTap: _onTargetTapped,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.red,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.red.withOpacity(0.5),
                              blurRadius: 10,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.touch_app,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
              ],
            )
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.sports_esports,
                    size: 100,
                    color: Colors.purple,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    widget.game.name,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.game.description,
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  FilledButton.icon(
                    onPressed: _startGame,
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Start Game'),
                  ),
                ],
              ),
            ),
    );
  }
}
