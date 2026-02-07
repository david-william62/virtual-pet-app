import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'dart:async';
import '../../providers/pet_state_provider.dart';
import '../../providers/mood_provider.dart';
import '../../providers/user_provider.dart';
import 'widgets/pet_animation.dart';
import 'widgets/state_indicators.dart';
import '../feeding/feeding_screen.dart';
import '../games/game_selection_screen.dart';

class PetScreen extends ConsumerStatefulWidget {
  const PetScreen({super.key});

  @override
  ConsumerState<PetScreen> createState() => _PetScreenState();
}

class _PetScreenState extends ConsumerState<PetScreen> {
  StreamSubscription? _accelerometerSubscription;
  DateTime? _lastShakeTime;

  @override
  void initState() {
    super.initState();
    _initializePet();
    _setupShakeDetection();
  }

  void _initializePet() {
    final user = ref.read(currentUserProvider).value;
    if (user != null) {
      ref.read(currentPetProvider.notifier).loadPet(user.id);
    }
  }

  void _setupShakeDetection() {
    _accelerometerSubscription = accelerometerEventStream().listen((event) {
      final acceleration = event.x.abs() + event.y.abs() + event.z.abs();
      
      // Detect shake (threshold: 25)
      if (acceleration > 25) {
        final now = DateTime.now();
        if (_lastShakeTime == null || 
            now.difference(_lastShakeTime!).inSeconds > 1) {
          _lastShakeTime = now;
          ref.read(currentPetProvider.notifier).handleShake();
          _showInteractionFeedback('Shake!');
        }
      }
    });
  }

  void _showInteractionFeedback(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(milliseconds: 500),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void dispose() {
    _accelerometerSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final petAsync = ref.watch(currentPetProvider);
    final mood = ref.watch(moodProvider);
    final user = ref.watch(currentUserProvider).value;

    return Scaffold(
      appBar: AppBar(
        title: petAsync.when(
          data: (pet) => Text(pet?.name ?? 'Virtual Pet'),
          loading: () => const Text('Loading...'),
          error: (_, __) => const Text('Error'),
        ),
        actions: [
          // Currency display
          if (user != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Icon(Icons.monetization_on, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    '${user.currency}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          // Settings/Logout
          PopupMenuButton(
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout),
                    SizedBox(width: 8),
                    Text('Logout'),
                  ],
                ),
              ),
            ],
            onSelected: (value) {
              if (value == 'logout') {
                ref.read(currentUserProvider.notifier).logout();
              }
            },
          ),
        ],
      ),
      body: petAsync.when(
        data: (pet) {
          if (pet == null) {
            return const Center(
              child: Text('No pet found. Please create one.'),
            );
          }

          return Column(
            children: [
              // State indicators
              Padding(
                padding: const EdgeInsets.all(16),
                child: StateIndicators(state: pet.state),
              ),
              
              // Pet animation with gestures
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref.read(currentPetProvider.notifier).handleTap();
                    _showInteractionFeedback('Tap!');
                  },
                  onLongPress: () {
                    ref.read(currentPetProvider.notifier).handleLongPress();
                    _showInteractionFeedback('Love!');
                  },
                  onHorizontalDragEnd: (_) {
                    ref.read(currentPetProvider.notifier).handleSwipe();
                    _showInteractionFeedback('Swipe!');
                  },
                  child: Center(
                    child: PetAnimationWidget(mood: mood),
                  ),
                ),
              ),
              
              // Action buttons
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _ActionButton(
                      icon: Icons.restaurant,
                      label: 'Feed',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const FeedingScreen(),
                          ),
                        );
                      },
                    ),
                    _ActionButton(
                      icon: Icons.sports_esports,
                      label: 'Play',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const GameSelectionScreen(),
                          ),
                        );
                      },
                    ),
                    _ActionButton(
                      icon: Icons.people,
                      label: 'Social',
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Social features coming soon!')),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error: $error'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _initializePet,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FilledButton.tonal(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.all(20),
            shape: const CircleBorder(),
          ),
          child: Icon(icon, size: 32),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium,
        ),
      ],
    );
  }
}
