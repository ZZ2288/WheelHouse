import 'ar.dart';

class CartItem {
  final ar car;
  final DateTime startDate;
  final DateTime endDate;
  final double totalPrice;

  CartItem({
    required this.car,
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
  });
}

List<CartItem> cartItems = [];
