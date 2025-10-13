import 'package:florist/catalogDetail.dart';
import 'package:flutter/material.dart';

class Shirtpage extends StatefulWidget {
  const Shirtpage({super.key});

  @override
  State<Shirtpage> createState() => _ShirtPageState();
}

class _ShirtPageState extends State<Shirtpage> {
  final List<Map<String, dynamic>> flowers = [
    {'name': 'Hoodie Couple', 'price': 285, 'image': 'assets/images/hoodiecouple.jpeg'},
    {'name': 'Shirt Couple', 'price': 160, 'image': 'assets/images/shirtcouple.jpeg'},
    {'name': 'Shirt Men', 'price': 90, 'image': 'assets/images/men1.jpeg'},
    {'name': 'Shirt Women', 'price': 85, 'image': 'assets/images/women.jpeg'},
    {'name': 'Dream Tour', 'price': 75, 'image': 'assets/images/dreamtour.jpeg'},
    {'name': 'First Fruit', 'price': 60, 'image': 'assets/images/firstfruit.jpeg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: AppBar(
          backgroundColor: const Color(0xFFFBFBFB),
          elevation: 0,
          automaticallyImplyLeading: false,
          titleSpacing: 0,
          title: Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new, size: 22),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      "Shirt",
                      style: TextStyle(
                        fontFamily: "Rubik",
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.search, size: 26),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),

      // === BODY ===
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Catalog',
                  style: TextStyle(
                    fontSize: 20,
                    fontFamily: "Rubik",
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                Icon(Icons.tune, color: Colors.grey, size: 20),
              ],
            ),
            const SizedBox(height: 16),

            // Gunakan Expanded agar Grid scrollable dan tidak overflow
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.zero,
                itemCount: flowers.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  childAspectRatio: 175 / 180, // biar proporsinya pas
                ),
                itemBuilder: (context, index) {
                  final item = flowers[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Catalogdetail(
                            name: item['name'],
                            price: item['price'],
                            image: item['image'],
                          ),
                        ),
                      );
                    },
                    child: Container(
                      height: 180,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 10,
                              left: 10,
                              right: 10,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Image.asset(
                                item['image'],
                                width: double.infinity,
                                height: 101,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      item['name'],
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      "\$${item['price']}",
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFFA888B5),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                const Icon(
                                  Icons.shopping_cart,
                                  color: Color(0xFFA888B5),
                                  size: 18,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
