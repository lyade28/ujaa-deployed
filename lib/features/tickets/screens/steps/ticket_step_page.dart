import 'package:flutter/material.dart';

import '../../../../app/theme/app_theme.dart';
import '../../models/purchase_state.dart';

class TicketStepPage extends StatelessWidget {
  const TicketStepPage({required this.state, super.key});

  final PurchaseState state;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Text('Votre billet', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 6),
        Text(
          'Le paiement est validé. Votre ticket est prêt.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Icon(Icons.qr_code_2_rounded, size: 110, color: AppColors.primary),
                const SizedBox(height: 10),
                const Text('Billet confirmé', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                Text(state.selectedOption?.name ?? '-'),
                const SizedBox(height: 6),
                Text(
                  '${state.ticketCount} billet${state.ticketCount > 1 ? 's' : ''}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Text(state.summary, textAlign: TextAlign.center),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: const [
                    Chip(label: Text('Partager le billet')),
                    Chip(label: Text('Télécharger PDF')),
                    Chip(label: Text('Ajouter au wallet')),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
