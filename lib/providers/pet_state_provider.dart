import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/models/pet_state.dart';
import '../core/models/pet.dart';
import '../core/config/game_config.dart';
import '../services/database_service.dart';

/// Provider for current pet
final currentPetProvider = StateNotifierProvider<PetNotifier, AsyncValue<Pet?>>((ref) {
  return PetNotifier(ref);
});

/// Pet state notifier with background decay timer
class PetNotifier extends StateNotifier<AsyncValue<Pet?>> {
  final Ref _ref;
  Timer? _decayTimer;
  final DatabaseService _databaseService = DatabaseService();

  PetNotifier(this._ref) : super(const AsyncValue.loading()) {
    _startDecayTimer();
  }

  /// Load pet for current user
  Future<void> loadPet(String userId) async {
    state = const AsyncValue.loading();
    try {
      final pet = await _databaseService.getPetByOwner(userId);
      state = AsyncValue.data(pet);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  /// Create new pet
  Future<void> createPet({
    required String userId,
    required String petName,
  }) async {
    try {
      final pet = Pet.create(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        ownerId: userId,
        name: petName,
      );
      
      final createdPet = await _databaseService.createPet(pet);
      state = AsyncValue.data(createdPet);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  /// Update pet state
  Future<void> updatePetState(PetState newState) async {
    final currentPet = state.value;
    if (currentPet == null) return;

    final updatedPet = currentPet.updateState(newState);
    state = AsyncValue.data(updatedPet);

    // Persist to database
    try {
      await _databaseService.updatePet(updatedPet);
    } catch (e) {
      // Handle error silently or retry
    }
  }

  /// Feed pet
  Future<void> feedPet({
    required int hungerRestore,
    required int healthEffect,
    required int happinessEffect,
    bool isFavorite = false,
  }) async {
    final currentPet = state.value;
    if (currentPet == null) return;

    var newState = currentPet.state;
    
    // Apply hunger restoration
    newState = newState.updateHunger(hungerRestore);
    
    // Apply health effect (check for overfeeding)
    if (newState.hunger > GameConfig.overfeedingThreshold) {
      newState = newState.updateHealth(-GameConfig.overfeedingHealthPenalty);
    } else {
      newState = newState.updateHealth(healthEffect);
    }
    
    // Apply happiness effect (with favorite bonus)
    final totalHappiness = happinessEffect + (isFavorite ? 10 : 0);
    newState = newState.updateHappiness(totalHappiness);

    await updatePetState(newState);
  }

  /// Handle tap interaction
  Future<void> handleTap() async {
    final currentPet = state.value;
    if (currentPet == null) return;

    final newState = currentPet.state.updateHappiness(GameConfig.tapHappinessBonus);
    await updatePetState(newState);
  }

  /// Handle long press interaction
  Future<void> handleLongPress() async {
    final currentPet = state.value;
    if (currentPet == null) return;

    final newState = currentPet.state.updateHappiness(GameConfig.longPressHappinessBonus);
    await updatePetState(newState);
  }

  /// Handle swipe interaction
  Future<void> handleSwipe() async {
    final currentPet = state.value;
    if (currentPet == null) return;

    final newState = currentPet.state.updateHappiness(GameConfig.swipeHappinessBonus);
    await updatePetState(newState);
  }

  /// Handle shake interaction
  Future<void> handleShake() async {
    final currentPet = state.value;
    if (currentPet == null) return;

    var newState = currentPet.state;
    newState = newState.updateHappiness(GameConfig.shakeHappinessBonus);
    newState = newState.updateEnergy(-GameConfig.shakeEnergyLoss);
    
    await updatePetState(newState);
  }

  /// Deduct energy for game
  Future<bool> deductEnergy(int amount) async {
    final currentPet = state.value;
    if (currentPet == null) return false;

    if (currentPet.state.energy < amount) {
      return false; // Not enough energy
    }

    final newState = currentPet.state.updateEnergy(-amount);
    await updatePetState(newState);
    return true;
  }

  /// Add game rewards
  Future<void> addGameRewards({
    required int happinessBonus,
  }) async {
    final currentPet = state.value;
    if (currentPet == null) return;

    final newState = currentPet.state.updateHappiness(happinessBonus);
    await updatePetState(newState);
  }

  /// Start background decay timer
  void _startDecayTimer() {
    _decayTimer?.cancel();
    _decayTimer = Timer.periodic(GameConfig.decayInterval, (_) {
      _applyDecay();
    });
  }

  /// Apply natural decay to pet state
  void _applyDecay() {
    final currentPet = state.value;
    if (currentPet == null) return;

    final healthDecay = currentPet.state.hunger < GameConfig.lowHungerThreshold
        ? GameConfig.healthDecayRateWhenHungry
        : 0;

    final newState = currentPet.state.applyDecay(
      hungerDecay: GameConfig.hungerDecayRate,
      energyDecay: GameConfig.energyDecayRate,
      healthDecay: healthDecay,
    );

    updatePetState(newState);
  }

  @override
  void dispose() {
    _decayTimer?.cancel();
    super.dispose();
  }
}

/// Provider for current pet state (convenience)
final petStateProvider = Provider<PetState?>((ref) {
  final pet = ref.watch(currentPetProvider).value;
  return pet?.state;
});
