enum TripType { urban, interurban }

enum TransportType { car, bus, train, ferry }

extension TripTypeLabel on TripType {
  String get label => this == TripType.urban ? 'Urbain' : 'Interurbain';
}

extension TransportTypeLabel on TransportType {
  String get label {
    switch (this) {
      case TransportType.car:
        return 'Voiture particulière';
      case TransportType.bus:
        return 'Bus';
      case TransportType.train:
        return 'Train';
      case TransportType.ferry:
        return 'Ferry';
    }
  }
}

class TicketOption {
  const TicketOption({
    required this.name,
    required this.validity,
    required this.price,
    required this.badge,
  });

  final String name;
  final String validity;
  final double price;
  final String badge;
}
