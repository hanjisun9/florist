import 'package:florist/catalogDetail.dart';
import 'package:flutter/material.dart';

class Tablepage extends StatefulWidget {
  const Tablepage({super.key});

  @override
  State<Tablepage> createState() => _TablePageState();
}

class _TablePageState extends State<Tablepage> {
  final List<Map<String, dynamic>> table = [
    {
      'name': 'Romantic Pink',
      'price': 200,
      'image': 'assets/images/romanticPink.jpeg',
    },
    {
      'name': 'White Classic',
      'price': 420,
      'image': 'assets/images/whiteClassic.jpeg',
    },
    {
      'name': 'Romantic Tuscan',
      'price': 380,
      'image': 'assets/images/romanticTuscan.jpeg',
    },
    {
      'name': 'Rustic Country',
      'price': 290,
      'image': 'assets/images/rusticCountry.jpeg',
    },
    {
      'name': 'Dreamy Luxury',
      'price': 412,
      'image': 'assets/images/dreamyLuxury.jpeg',
    },
    {
      'name': 'Garden Party',
      'price': 128,
      'image': 'assets/images/gardenParty.jpeg',
    },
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
                      "Table Wedding",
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
                itemCount: table.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  childAspectRatio: 175 / 180, // biar proporsinya pas
                ),
                itemBuilder: (context, index) {
                  final item = table[index];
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
                                        fontSize: 16,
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
