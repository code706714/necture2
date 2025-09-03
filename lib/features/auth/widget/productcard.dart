import 'package:flutter/material.dart';
import 'package:nacture2/features/auth/view/detiels.dart'; 

class ProductCard extends StatelessWidget {
  final String image, name, qty, price;

  const ProductCard({
    super.key,
    required this.image,
    required this.name,
    required this.qty,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    final tag = 'product-image-$name'; // 👈 لازم يكون فريد

    return GestureDetector(
      onTap: () {
        Navigator.push(
         context,
          PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 650), 
         pageBuilder: (_, __, ___) => ProductDetailScreen(
         image: image,
         name: name,
         qty: qty,
         price: price,
         tag: 'product-image-$name',
         ),
       ),
     );

      },
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero( // ✅ لف الصورة هنا
              tag: tag,
              child: Image.asset(image, height: 100, width: 100, fit: BoxFit.contain),
            ),
            const SizedBox(height: 8),
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(qty, style: const TextStyle(color: Colors.grey)),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 18),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
