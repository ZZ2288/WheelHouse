import 'ar.dart';
import 'Client.dart';

class Rental {
  final ar car;
  final DateTime startDate;
  final DateTime endDate;
  final double totalPrice;
  final Client client;

  Rental({
    required this.car,
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
    required this.client,
  });
}

List<Rental> rentalsList = [];
