class CartItem {
  final String name;
  final String image;
  final int price;
  final int size;
  final int sugar;
  int quantity;

  CartItem({
    required this.name,
    required this.image,
    required this.price,
    required this.size,
    required this.sugar,
    required this.quantity,
  });
}

/// ليستة جلوبال مؤقتة (ممكن بعدين نعملها ب state management زي Bloc/Provider)
List<CartItem> cartItems = [];
