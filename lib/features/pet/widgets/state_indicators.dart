import 'package:flutter/material.dart';
import '../../../core/models/pet_state.dart';

class StateIndicators extends StatelessWidget {
  final PetState state;

  const StateIndicators({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _StateBar(
          label: 'Hunger',
          value: state.hunger,
          color: Colors.orange,
          icon: Icons.restaurant,
        ),
        const SizedBox(height: 8),
        _StateBar(
          label: 'Happiness',
          value: state.happiness,
          color: Colors.pink,
          icon: Icons.favorite,
        ),
        const SizedBox(height: 8),
        _StateBar(
          label: 'Health',
          value: state.health,
          color: Colors.green,
          icon: Icons.favorite_border,
        ),
        const SizedBox(height: 8),
        _StateBar(
          label: 'Energy',
          value: state.energy,
          color: Colors.blue,
          icon: Icons.bolt,
        ),
      ],
    );
  }
}

class _StateBar extends StatelessWidget {
  final String label;
  final int value;
  final Color color;
  final IconData icon;

  const _StateBar({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 8),
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        Expanded(
          child: Stack(
            children: [
              Container(
                height: 20,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              FractionallySizedBox(
                widthFactor: value / 100,
                child: Container(
                  height: 20,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(10),
                    gradient: LinearGradient(
                      colors: [
                        color,
                        color.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 35,
          child: Text(
            '$value',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}
