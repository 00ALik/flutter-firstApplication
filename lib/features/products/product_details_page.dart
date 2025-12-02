import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_application_1/core/routing/route_names.dart';

class ProductDetailsPage extends StatelessWidget {
  final String productId;

  const ProductDetailsPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    // مثال بيانات مؤقتة (في الحقيقة تجي من API)
    final product = {
      'id': productId,
      'name': 'كرة قدم احترافية',
      'price': 45.0,
      'description': 'كرة قدم عالية الجودة مصنوعة من الجلد الصناعي، مناسبة للمباريات والتدريبات.',
      'image': 'https://cdn-icons-png.flaticon.com/512/2947/2947997.png'
    };

    return Scaffold(
      appBar: AppBar(
        title: Text('تفاصيل المنتج'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورة المنتج
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  product['image'] as String,
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // اسم المنتج
            Text(
              product['name'] as String,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            // السعر
            Text(
              '${product['price']} \$',
              style: const TextStyle(
                fontSize: 18,
                color: Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 16),

            // الوصف
            Text(
              product['description'] as String,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),

            const SizedBox(height: 32),

            // الأزرار
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton.icon(
                  onPressed: () => context.go(RoutePaths.products),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('رجوع'),
                ),
                FilledButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('تمت إضافة المنتج إلى السلة 🛒')),
                    );
                  },
                  icon: const Icon(Icons.shopping_cart),
                  label: const Text('أضف إلى السلة'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}