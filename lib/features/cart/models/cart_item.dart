class CartItem {
  final String name;
  final String description;
  final String emoji;
  final double price;
  final int quantity;

  const CartItem({
    required this.name,
    required this.description,
    required this.emoji,
    required this.price,
    required this.quantity,
  });

  double get total => price * quantity;
}
