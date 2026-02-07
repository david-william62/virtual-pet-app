import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/enums/mood.dart';
import 'pet_state_provider.dart';

/// Provider for current pet mood (computed from state)
final moodProvider = Provider<Mood>((ref) {
  final petState = ref.watch(petStateProvider);
  
  if (petState == null) {
    return Mood.neutral;
  }

  return Mood.fromPetState(
    hunger: petState.hunger,
    happiness: petState.happiness,
    health: petState.health,
    energy: petState.energy,
  );
});
