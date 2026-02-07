import 'package:flutter/material.dart';
import '../../../core/enums/mood.dart';

/// Pet animation widget
/// Note: This is a placeholder. In production, you would use Lottie animations
class PetAnimationWidget extends StatelessWidget {
  final Mood mood;

  const PetAnimationWidget({
    super.key,
    required this.mood,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Placeholder pet visual
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: _getMoodColors(),
              ),
              boxShadow: [
                BoxShadow(
                  color: _getMoodColors().first.withOpacity(0.5),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Center(
              child: Icon(
                _getMoodIcon(),
                size: 100,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _getMoodText(),
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap, swipe, or shake to interact!',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                ),
          ),
        ],
      ),
    );
  }

  List<Color> _getMoodColors() {
    switch (mood) {
      case Mood.happy:
        return [Colors.yellow.shade300, Colors.orange.shade400];
      case Mood.sad:
        return [Colors.blue.shade300, Colors.blue.shade600];
      case Mood.sick:
        return [Colors.green.shade300, Colors.green.shade600];
      case Mood.tired:
        return [Colors.purple.shade300, Colors.purple.shade600];
      case Mood.neutral:
        return [Colors.grey.shade300, Colors.grey.shade500];
    }
  }

  IconData _getMoodIcon() {
    switch (mood) {
      case Mood.happy:
        return Icons.sentiment_very_satisfied;
      case Mood.sad:
        return Icons.sentiment_dissatisfied;
      case Mood.sick:
        return Icons.sick;
      case Mood.tired:
        return Icons.bedtime;
      case Mood.neutral:
        return Icons.sentiment_neutral;
    }
  }

  String _getMoodText() {
    switch (mood) {
      case Mood.happy:
        return 'Happy! 😊';
      case Mood.sad:
        return 'Hungry... 😢';
      case Mood.sick:
        return 'Feeling Sick 🤒';
      case Mood.tired:
        return 'Tired 😴';
      case Mood.neutral:
        return 'Feeling OK 😐';
    }
  }
}

// TODO: Replace with actual Lottie animations
// Example implementation with Lottie:
/*
import 'package:lottie/lottie.dart';

class PetAnimationWidget extends StatelessWidget {
  final Mood mood;

  const PetAnimationWidget({
    super.key,
    required this.mood,
  });

  @override
  Widget build(BuildContext context) {
    return Lottie.asset(
      mood.animationPath,
      width: 300,
      height: 300,
      fit: BoxFit.contain,
      repeat: true,
      animate: true,
      options: LottieOptions(
        enableMergePaths: true,
      ),
    );
  }
}
*/
