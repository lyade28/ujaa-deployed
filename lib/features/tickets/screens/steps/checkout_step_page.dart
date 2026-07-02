import 'package:flutter/material.dart';

import '../../../../app/theme/app_theme.dart';
import '../../models/purchase_state.dart';

class CheckoutStepPage extends StatelessWidget {
  const CheckoutStepPage({
    required this.state,
    required this.onChanged,
    super.key,
  });

  final PurchaseState state;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final unitPrice = state.selectedOption?.price;
    final total = state.totalAmount;
    final amountText = unitPrice == null ? '-' : total.toStringAsFixed(0);
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Text('Paiement', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 6),
        Text(
          'Indiquez le nombre de billets puis confirmez le paiement.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Récapitulatif', style: TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Text(state.summary),
                const SizedBox(height: 6),
                Text('Titre: ${state.selectedOption?.name ?? '-'}'),
                if (unitPrice != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Prix unitaire: ${unitPrice.toStringAsFixed(0)} FCFA',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Nombre de billets',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                IconButton.filled(
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                  ),
                  onPressed: state.ticketCount <= 1
                      ? null
                      : () {
                          state.ticketCount -= 1;
                          onChanged();
                        },
                  icon: const Icon(Icons.remove),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    '${state.ticketCount}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                ),
                IconButton.filled(
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                  ),
                  onPressed: state.ticketCount >= 99
                      ? null
                      : () {
                          state.ticketCount += 1;
                          onChanged();
                        },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: state.paymentMethod,
          items: const [
            DropdownMenuItem(value: 'Mobile Money', child: Text('Mobile Money')),
            DropdownMenuItem(value: 'Carte bancaire', child: Text('Carte bancaire')),
            DropdownMenuItem(value: 'Wallet Ujaa', child: Text('Wallet Ujaa')),
          ],
          onChanged: (value) {
            if (value == null) return;
            state.paymentMethod = value;
            onChanged();
          },
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.accent,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Text(
            'Total: $amountText FCFA',
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w800,
              fontSize: 20,
            ),
          ),
        ),
      ],
    );
  }
}
