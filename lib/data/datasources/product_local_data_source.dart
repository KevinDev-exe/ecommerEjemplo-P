import '../../domain/models/product.dart';

class ProductLocalDataSource {
  List<Product> getProducts() {
    return const [
      Product(
        id: '1',
        name: 'Nike Air Max 270',
        price: 150.00,
        description: 'Men\'s Shoes',
        imageUrl:
            'https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=1000&auto=format&fit=crop',
      ),
      Product(
        id: '2',
        name: 'Nike Blazer Mid 77',
        price: 100.00,
        description: 'Vintage Shoes',
        imageUrl:
            'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?q=80&w=1000&auto=format&fit=crop',
      ),
      Product(
        id: '3',
        name: 'Nike Air Force 1',
        price: 110.00,
        description: 'Classic Shoes',
        imageUrl:
            'https://images.unsplash.com/photo-1515955656352-a1fa3ffcd111?q=80&w=1000&auto=format&fit=crop',
      ),
      Product(
        id: '4',
        name: 'Nike React Infinity',
        price: 160.00,
        description: 'Running Shoes',
        imageUrl:
            'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?q=80&w=1000&auto=format&fit=crop',
      ),
    ];
  }
}

