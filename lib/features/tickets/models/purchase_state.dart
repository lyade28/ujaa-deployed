import 'transport_models.dart';

class PurchaseState {
  TripType? tripType;
  TransportType? transportType;
  String departure = '';
  String destination = '';
  DateTime? date;
  String? company;
  TicketOption? selectedOption;
  int ticketCount = 1;
  String paymentMethod = 'Mobile Money';

  double get totalAmount {
    final price = selectedOption?.price ?? 0;
    return price * ticketCount;
  }

  bool get isInterurban => tripType == TripType.interurban;

  bool get canContinueSearch {
    if (tripType == null || transportType == null) {
      return false;
    }
    if (isInterurban) {
      return departure.trim().isNotEmpty &&
          destination.trim().isNotEmpty &&
          date != null;
    }
    return company != null;
  }

  String get summary {
    final trip = tripType?.label ?? '-';
    final transport = transportType?.label ?? '-';
    if (isInterurban) {
      final day = date;
      final dateText = day == null
          ? '-'
          : '${day.day.toString().padLeft(2, '0')}/'
              '${day.month.toString().padLeft(2, '0')}/${day.year}';
      return '$trip • $transport • $departure -> $destination • $dateText';
    }
    return '$trip • $transport • ${company ?? '-'}';
  }
}
