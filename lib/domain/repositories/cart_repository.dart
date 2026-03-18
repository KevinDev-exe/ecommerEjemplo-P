import '../models/cart_item.dart';
import '../models/product.dart';

abstract class CartRepository {
  List<CartItem> getItems();

  void addProduct(Product product);

  void incrementQuantity(int index);

  void decrementQuantity(int index);

  double getSubtotal();
}

