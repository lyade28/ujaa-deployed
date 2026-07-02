import '../models/transport_models.dart';

class TicketCatalogService {
  const TicketCatalogService();

  List<String> urbanCompanies(TransportType type) {
    switch (type) {
      case TransportType.car:
        return const ['CityMove', 'Yango Local', 'Ujaa Ride'];
      case TransportType.bus:
        return const ['SOTRA', 'Urbain Express', 'BusCity'];
      case TransportType.train:
        return const ['Metro Rail', 'City Rail'];
      case TransportType.ferry:
        return const ['Lagoon Ferry', 'Aqua Line'];
    }
  }

  List<TicketOption> options({
    required TripType tripType,
    required TransportType transportType,
  }) {
    if (tripType == TripType.urban) {
      return const [
        TicketOption(
          name: 'Ticket Flash',
          validity: '90 min',
          price: 500,
          badge: 'Rapide',
        ),
        TicketOption(
          name: 'Pass Chill',
          validity: '24h',
          price: 1300,
          badge: 'Best value',
        ),
        TicketOption(
          name: 'Pass Urban Fun',
          validity: '7 jours',
          price: 4900,
          badge: 'Multi-trajets',
        ),
      ];
    }

    switch (transportType) {
      case TransportType.car:
        return const [
          TicketOption(
            name: 'Covoit Smart',
            validity: 'Trajet direct',
            price: 3200,
            badge: 'Eco',
          ),
          TicketOption(
            name: 'Confort Plus',
            validity: 'Clim + siège premium',
            price: 4900,
            badge: 'Confort',
          ),
        ];
      case TransportType.bus:
        return const [
          TicketOption(
            name: 'Express 1',
            validity: '1 trajet',
            price: 2500,
            badge: 'Top choix',
          ),
          TicketOption(
            name: 'Premium 1',
            validity: '1 trajet + bagage',
            price: 3900,
            badge: 'Premium',
          ),
        ];
      case TransportType.train:
        return const [
          TicketOption(
            name: 'Train Seconde',
            validity: '1 trajet',
            price: 5400,
            badge: 'Populaire',
          ),
          TicketOption(
            name: 'Train Première',
            validity: 'Siège réservé',
            price: 8200,
            badge: 'Business',
          ),
        ];
      case TransportType.ferry:
        return const [
          TicketOption(
            name: 'Ferry Classique',
            validity: '1 traversée',
            price: 4100,
            badge: 'Top choix',
          ),
          TicketOption(
            name: 'Ferry Fast',
            validity: 'Traversée express',
            price: 5900,
            badge: 'Rapide',
          ),
        ];
    }
  }
}
