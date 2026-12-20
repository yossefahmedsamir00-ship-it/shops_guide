import 'package:flutter/material.dart';

import '../data/shops_data.dart';
import '../models/shop.dart';
import 'shop_details_screen.dart';

// الشاشة الرئيسية: مربع بحث + شريط أقسام + قائمة المحلات
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // الكلام اللي المستخدم بيكتبه في البحث
  String searchText = '';

  // القسم المختار من الشريط اللي فوق
  String selectedCategory = 'الكل';

  // الكونترولر بتاع مربع البحث، عشان نقدر نفضيه من زرار (X)
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // بنشيل الهمزات والتاء المربوطة عشان البحث يشتغل
  // لو كتب "احمد" أو "أحمد" يلاقي نفس النتيجة
  String cleanText(String text) {
    return text
        .trim()
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي');
  }

  // بترجع المحلات اللي هتظهر: حسب القسم وحسب كلام البحث
  List<Shop> getFilteredShops() {
    String search = cleanText(searchText);

    return shops.where((Shop shop) {
      bool sameCategory =
          selectedCategory == 'الكل' || shop.category == selectedCategory;
      bool matchesSearch = search.isEmpty ||
          cleanText(shop.name).contains(search) ||
          cleanText(shop.category).contains(search);

      return sameCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    List<Shop> result = getFilteredShops();

    return Scaffold(
      appBar: AppBar(
        title: const Text('دليل محلات المنطقة'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // 1) مربع البحث
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: searchController,
              onChanged: (String value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'دوّر على محل... مثال: جيم',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchText.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          searchController.clear();
                          setState(() {
                            searchText = '';
                          });
                        },
                      ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // 2) شريط الأقسام
          SizedBox(
            height: 46,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: categories.map((String category) {
                bool isSelected = category == selectedCategory;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: isSelected ? Colors.teal : Colors.white,
                      foregroundColor: isSelected ? Colors.white : Colors.teal,
                      side: const BorderSide(color: Colors.teal),
                    ),
                    child: Text(category),
                  ),
                );
              }).toList(),
            ),
          ),

          // 3) عدد النتايج
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                'عدد المحلات: ${result.length}',
                style: const TextStyle(color: Colors.grey),
              ),
            ),
          ),

          // 4) قائمة المحلات أو رسالة "مفيش نتايج"
          Expanded(
            child: result.isEmpty ? buildEmptyResult() : buildShopsList(result),
          ),
        ],
      ),
    );
  }

  // الرسالة اللي بتظهر لو البحث ملقاش حاجة
  Widget buildEmptyResult() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.search_off, size: 60, color: Colors.grey),
          SizedBox(height: 12),
          Text('مفيش نتايج مطابقة'),
          SizedBox(height: 6),
          Text(
            'جرّب كلمة تانية أو غيّر القسم',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // قائمة المحلات، كل محل في كارت
  Widget buildShopsList(List<Shop> result) {
    return ListView.builder(
      itemCount: result.length,
      itemBuilder: (BuildContext context, int index) {
        Shop shop = result[index];

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.teal.shade50,
              child: Icon(
                iconForCategory(shop.category),
                color: Colors.teal,
              ),
            ),
            title: Text(shop.name),
            subtitle: Text('${shop.category} - ${shop.address}'),
            trailing: const Icon(Icons.arrow_back_ios, size: 16),
            // لما تدوس على المحل، بنفتح شاشة التفاصيل
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) =>
                      ShopDetailsScreen(shop: shop),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
