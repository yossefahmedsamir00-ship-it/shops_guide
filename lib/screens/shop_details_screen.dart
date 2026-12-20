import 'package:flutter/material.dart';

import '../data/shops_data.dart';
import '../models/shop.dart';

// شاشة تفاصيل المحل
class ShopDetailsScreen extends StatelessWidget {
  final Shop shop;

  const ShopDetailsScreen({super.key, required this.shop});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(shop.name),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // كارت فيه اسم المحل والقسم والتقييم
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.teal.shade50,
                    child: Icon(
                      iconForCategory(shop.category),
                      color: Colors.teal,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          shop.name,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          shop.category,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        // النجمة بتظهر بس لو عندنا تقييم حقيقي
                        if (shop.rating > 0) ...[
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 18,
                              ),
                              const SizedBox(width: 4),
                              Text('${shop.rating} من 5'),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // كارت فيه العنوان والتليفون والمواعيد
          Card(
            child: Column(
              children: [
                buildInfoRow(Icons.location_on, 'العنوان', shop.address),

                // لو عندنا إحداثيات، بنعرضها
                if (shop.lat != null && shop.lng != null) ...[
                  const Divider(height: 1),
                  buildInfoRow(
                    Icons.map,
                    'الموقع على الخريطة',
                    '${shop.lat}, ${shop.lng}',
                  ),
                ],

                // التليفون بيظهر بس لو عندنا رقم
                if (shop.phone.isNotEmpty) ...[
                  const Divider(height: 1),
                  buildInfoRow(Icons.phone, 'التليفون', shop.phone),
                ],

                // المواعيد بتظهر بس لو عندنا مواعيد
                if (shop.hours.isNotEmpty) ...[
                  const Divider(height: 1),
                  buildInfoRow(Icons.access_time, 'المواعيد', shop.hours),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // سطر واحد من سطور المعلومات
  Widget buildInfoRow(
    IconData icon,
    String title,
    String value, {
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: Colors.teal),
      title: Text(
        title,
        style: const TextStyle(fontSize: 13, color: Colors.grey),
      ),
      subtitle: Text(
        value,
        style: const TextStyle(fontSize: 16, color: Colors.black),
      ),
    );
  }
}
