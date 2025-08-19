import 'package:flutter/material.dart';
import 'package:section4/custom_drawer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static String id = "/homescreen";

  // بيانات تجريبية – غيّر مسارات الصور بما يناسبك
  final List<Map<String, dynamic>> _products = const [
    {
      "title": "T-Shirt",
      "price": 300,
      "rating": 55,
      "image": "assets/image1.jpg",
    },
    {
      "title": "Jacket",
      "price": 100,
      "rating": 666,
      "image": "assets/image2.jpg",
    },
    {
      "title": "Child Jacket",
      "price": 600,
      "rating": 323,
      "image": "assets/image3.jpg",
    },
    {
      "title": "Hooded",
      "price": 700,
      "rating": 88,
      "image": "assets/image4.jpg",
    },
  ];

  // ignore: annotate_overrides
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      drawer: CustomDrawer(),
      body: SafeArea(
        child: SingleChildScrollView(
          //  علشان ما يحصلش Overflow
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //  Search + notification
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Find Your Product",
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.all(10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications),
                      color: Colors.red,
                      iconSize: 40,
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                //  Banner
                Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(133, 227, 187, 124),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Image.asset("assets/freed.png", fit: BoxFit.cover),
                ),

                const SizedBox(height: 20),

                // Chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Padding(
                    padding: const EdgeInsets.all(9.0),
                    child: Row(
                      children: [
                        _chip("All", selected: true),
                        _chip(" Category"),
                        _chip("Top"),
                        _chip("Recommended"),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                //  Horizontal products
                SizedBox(
                  height: 250,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _products.length,
                    itemBuilder: (context, i) =>
                        _productItem(_products[i], width: 160),

                    // هنا بتتحكم في المسافة بين الكروت
                    separatorBuilder: (context, i) => const SizedBox(width: 18),
                  ),
                ),
                const SizedBox(height: 10),

                //  Newest Products
                const Text(
                  "Newest Products",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.72,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemBuilder: (context, i) => _productItem(_products[i]),
                ),
              ],
            ),
          ),
        ),
      ),
    ); // scafold
  }

  // chip helper
  Widget _chip(String text, {bool selected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.grey[800] : Colors.grey,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  // card helper (تستخدم في الليست الأفقية والـ Grid)
  Widget _productItem(
    Map<String, dynamic> p, {
    double width = double.infinity,
  }) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة + قلب
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 1.2,
                child: Image.asset(
                  p["image"],
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      const Center(child: Icon(Icons.image_not_supported)),
                ),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 16,
                  child: const Icon(
                    Icons.favorite,
                    color: Colors.red,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),

          // عنوان + تقييم + سعر
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p["title"],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, size: 16, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(
                      "(${p["rating"]})",
                      style: const TextStyle(fontSize: 12),
                    ),
                    const Spacer(),
                    Text(
                      "\$${p["price"]}",
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
