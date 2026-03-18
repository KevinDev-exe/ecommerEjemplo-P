import '../../domain/models/cart_item.dart';
import '../../domain/models/product.dart';
import '../../domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final List<CartItem> _items = [];

  @override
  void addProduct(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index == -1) {
      _items.add(CartItem(product: product, quantity: 1));
    } else {
      _items[index].quantity++;
    }
  }

  @override
  void decrementQuantity(int index) {
    if (index < 0 || index >= _items.length) return;
    final item = _items[index];
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.removeAt(index);
    }
  }

  @override
  List<CartItem> getItems() {
    return List.unmodifiable(_items);
  }

  @override
  void incrementQuantity(int index) {
    if (index < 0 || index >= _items.length) return;
    _items[index].quantity++;
  }

  @override
  double getSubtotal() {
    return _items.fold(0, (sum, item) => sum + item.totalPrice);
  }
}

