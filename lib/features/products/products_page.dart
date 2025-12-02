import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/routing/route_names.dart';
import 'package:go_router/go_router.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Products')),
      body: Center(
        child: FilledButton(
          onPressed: () => context.go('${RoutePaths.products}/42'),
          child: Text('اذهب لتفاصيل المنتج 42'),
        ),
      ),
    );
  }
}
