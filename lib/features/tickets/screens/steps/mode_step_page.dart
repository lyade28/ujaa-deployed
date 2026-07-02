import 'package:flutter/material.dart';

import '../../models/purchase_state.dart';
import '../../models/transport_models.dart';

class ModeStepPage extends StatelessWidget {
  const ModeStepPage({
    required this.state,
    required this.onChanged,
    super.key,
  });

  final PurchaseState state;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Text(
          'Comment souhaitez-vous voyager ?',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          'Choisissez un type de trajet puis un mode de transport.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        _ChoiceCard<TripType>(
          title: 'Type de trajet',
          values: TripType.values,
          selected: state.tripType,
          label: (value) => value.label,
          icon: (value) => value == TripType.urban ? Icons.location_city : Icons.route,
          onTap: (value) {
            state.tripType = value;
            state.transportType = null;
            onChanged();
          },
        ),
        const SizedBox(height: 12),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          child: state.tripType == null
              ? const _PendingCard()
              : _ChoiceCard<TransportType>(
                  key: const ValueKey<String>('transport-card'),
                  title: 'Type de transport',
                  values: TransportType.values,
                  selected: state.transportType,
                  label: (value) => value.label,
                  icon: (value) {
                    switch (value) {
                      case TransportType.car:
                        return Icons.directions_car;
                      case TransportType.bus:
                        return Icons.directions_bus;
                      case TransportType.train:
                        return Icons.train;
                      case TransportType.ferry:
                        return Icons.directions_boat;
                    }
                  },
                  onTap: (value) {
                    state.transportType = value;
                    onChanged();
                  },
                ),
        ),
      ],
    );
  }
}

class _ChoiceCard<T> extends StatelessWidget {
  const _ChoiceCard({
    required this.title,
    required this.values,
    required this.selected,
    required this.label,
    required this.icon,
    required this.onTap,
    super.key,
  });

  final String title;
  final List<T> values;
  final T? selected;
  final String Function(T value) label;
  final IconData Function(T value) icon;
  final ValueChanged<T> onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Column(
              children: values.map((item) {
                final isSelected = selected == item;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => onTap(item),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: isSelected ? const Color(0xFFECF8E4) : Colors.white,
                        border: Border.all(
                          color: isSelected ? const Color(0xFF0E2724) : const Color(0xFFD7E2D5),
                          width: isSelected ? 1.4 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(icon(item), color: const Color(0xFF0E2724)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              label(item),
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                          Icon(
                            isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
                            color: const Color(0xFF0E2724),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _PendingCard extends StatelessWidget {
  const _PendingCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      key: const ValueKey<String>('pending-card'),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            const Icon(Icons.info_outline, color: Color(0xFF4B5D58)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Choisissez d’abord le type de trajet pour afficher les transports.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
