import 'package:flutter/material.dart';

import '../models/purchase_state.dart';
import '../models/transport_models.dart';
import '../services/ticket_catalog_service.dart';
import '../widgets/fun_background.dart';
import '../widgets/step_scaffold.dart';
import 'steps/checkout_step_page.dart';
import 'steps/form_step_page.dart';
import 'steps/mode_step_page.dart';
import 'steps/results_step_page.dart';
import 'steps/ticket_step_page.dart';

class TicketFlowPage extends StatefulWidget {
  const TicketFlowPage({super.key, this.initialStep = 0});

  /// 0 = première étape (« Comment souhaitez-vous voyager ? »).
  final int initialStep;

  @override
  State<TicketFlowPage> createState() => _TicketFlowPageState();
}

class _TicketFlowPageState extends State<TicketFlowPage> {
  final PurchaseState _state = PurchaseState();
  final TicketCatalogService _catalogService = const TicketCatalogService();
  late int _step;

  @override
  void initState() {
    super.initState();
    _step = widget.initialStep.clamp(0, 4);
  }

  String get _primaryLabel {
    switch (_step) {
      case 1:
        return 'Voir les titres disponibles';
      case 2:
        return 'Continuer';
      case 3:
        return 'Confirmer et payer';
      default:
        return 'Terminer';
    }
  }

  List<String> get _companies {
    final transport = _state.transportType ?? TransportType.bus;
    return _catalogService.urbanCompanies(transport);
  }

  List<TicketOption> get _options {
    final trip = _state.tripType ?? TripType.urban;
    final transport = _state.transportType ?? TransportType.bus;
    return _catalogService.options(tripType: trip, transportType: transport);
  }

  Widget _buildStep() {
    switch (_step) {
      case 0:
        return ModeStepPage(state: _state, onChanged: _onModeChanged);
      case 1:
        return FormStepPage(
          state: _state,
          companies: _companies,
          onChanged: _refresh,
        );
      case 2:
        return ResultsStepPage(
          state: _state,
          options: _options,
          onChanged: _refresh,
        );
      case 3:
        return CheckoutStepPage(state: _state, onChanged: _refresh);
      default:
        return TicketStepPage(state: _state);
    }
  }

  void _refresh() => setState(() {});

  void _onModeChanged() {
    setState(() {});
    if (_state.tripType != null && _state.transportType != null && _step == 0) {
      Future<void>.delayed(const Duration(milliseconds: 120), () {
        if (!mounted || _step != 0) return;
        setState(() => _step = 1);
      });
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(milliseconds: 1400),
      ),
    );
  }

  void _goNext() {
    if (_step == 1 && !_state.canContinueSearch) {
      _showError('Veuillez remplir les champs obligatoires.');
      return;
    }
    if (_step == 2 && _state.selectedOption == null) {
      _showError('Sélectionnez un titre pour continuer.');
      return;
    }
    if (_step == 3 && _state.ticketCount < 1) {
      _showError('Indiquez au moins un billet.');
      return;
    }
    if (_step < 4) {
      setState(() => _step += 1);
    }
  }

  void _goBack() {
    if (_step > 0) {
      setState(() => _step -= 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FunBackground(
        child: SafeArea(
          top: false,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            child: StepScaffold(
              key: ValueKey<int>(_step),
              stepIndex: _step,
              totalSteps: 5,
              summary: _state.summary,
              body: _buildStep(),
              primaryLabel: _step == 4 ? 'Recommencer' : _primaryLabel,
              onPrimaryTap: _step == 4
                  ? () {
                      setState(() {
                        _step = 0;
                        _state.ticketCount = 1;
                      });
                    }
                  : _goNext,
              showBack: _step > 0,
              showPrimary: _step != 0,
              onBackTap: _goBack,
            ),
          ),
        ),
      ),
    );
  }
}
