import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/config/environment.dart';
import 'core/supabase/supabase_client_provider.dart';
import 'data/datasources/product_remote_data_source.dart';
import 'data/repositories/cart_repository_impl.dart';
import 'data/repositories/product_repository_impl.dart';
import 'domain/repositories/cart_repository.dart';
import 'domain/repositories/product_repository.dart';
import 'presentation/screens/home_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Environment.init();

  final supabaseUrl = Environment.supabaseUrl;
  final supabaseAnonKey = Environment.supabaseAnonKey;

  await Supabase.initialize(url: supabaseUrl, anonKey: supabaseAnonKey);

  SupabaseClientProvider.init(
    supabaseUrl: supabaseUrl,
    supabaseAnonKey: supabaseAnonKey,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final remoteDataSource = ProductRemoteDataSource(
      SupabaseClientProvider.instance.client,
    );
    final ProductRepository productRepository = ProductRepositoryImpl(
      remoteDataSource,
    );
    final CartRepository cartRepository = CartRepositoryImpl();

    return MaterialApp(
      title: 'Checkout Screens',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: HomeScreen(
        productRepository: productRepository,
        cartRepository: cartRepository,
      ),
    );
  }
}
