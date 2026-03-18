import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/product_model.dart';

class ProductRemoteDataSource {
  ProductRemoteDataSource(this._client);

  final SupabaseClient _client;

  Future<List<ProductModel>> getProducts() async {
    final List<dynamic> response =
        await _client.from('products').select('*');

    return response
        .cast<Map<String, dynamic>>()
        .map(ProductModel.fromMap)
        .toList();
  }
}

