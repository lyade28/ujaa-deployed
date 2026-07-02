import 'package:flutter/material.dart';

import '../../../../app/theme/app_theme.dart';
import '../../models/purchase_state.dart';

class FormStepPage extends StatelessWidget {
  const FormStepPage({
    required this.state,
    required this.companies,
    required this.onChanged,
    super.key,
  });

  final PurchaseState state;
  final List<String> companies;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final uniqueCompanies = companies.toSet().toList();
    final selectedCompany = uniqueCompanies.contains(state.company)
        ? state.company
        : null;

    if (state.company != selectedCompany) {
      state.company = selectedCompany;
    }

    if (state.isInterurban) {
      return ListView(
        padding: EdgeInsets.zero,
        children: [
          Text(
            'Renseignez votre trajet',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            'Indiquez le départ, la destination et la date de voyage.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          TextFormField(
            initialValue: state.departure,
            decoration: const InputDecoration(labelText: 'Point de départ'),
            onChanged: (value) {
              state.departure = value;
              onChanged();
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            initialValue: state.destination,
            decoration: const InputDecoration(labelText: 'Destination'),
            onChanged: (value) {
              state.destination = value;
              onChanged();
            },
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.calendar_month),
              title: Text(
                state.date == null
                    ? 'Choisir la date'
                    : 'Date: ${state.date!.day.toString().padLeft(2, '0')}/'
                        '${state.date!.month.toString().padLeft(2, '0')}/'
                        '${state.date!.year}',
              ),
              onTap: () async {
                final now = DateTime.now();
                final picked = await showDatePicker(
                  context: context,
                  firstDate: now,
                  lastDate: DateTime(now.year + 1),
                  initialDate: state.date ?? now,
                );
                if (picked != null) {
                  state.date = picked;
                  onChanged();
                }
              },
            ),
          ),
        ],
      );
    }

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Text(
          'Choisissez votre compagnie',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          'Sélectionnez une compagnie disponible pour ce transport.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        if (uniqueCompanies.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: AppColors.textSecondary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Aucune compagnie disponible pour le moment.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          ...uniqueCompanies.map(
            (name) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _CompanySelectionCard(
                name: name,
                selected: selectedCompany == name,
                onTap: () {
                  state.company = name;
                  onChanged();
                },
              ),
            ),
          ),
      ],
    );
  }
}

class _CompanySelectionCard extends StatelessWidget {
  const _CompanySelectionCard({
    required this.name,
    required this.selected,
    required this.onTap,
  });

  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: selected
                ? AppColors.primary.withValues(alpha: 0.07)
                : AppColors.white,
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
              width: selected ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: selected
                        ? AppColors.accent.withValues(alpha: 0.45)
                        : AppColors.softBackground,
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.directions_bus_filled_rounded,
                    color: selected ? AppColors.primary : AppColors.textSecondary,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                              letterSpacing: -0.2,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Transport interurbain',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  child: Icon(
                    selected
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: selected ? AppColors.primary : AppColors.border,
                    size: 28,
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
