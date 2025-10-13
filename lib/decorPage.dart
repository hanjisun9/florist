import 'package:florist/birthday.dart';
import 'package:florist/catalogDetail.dart';
import 'package:florist/catalogG.dart';
import 'package:florist/engagement.dart';
import 'package:florist/wedding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Decorpage extends StatefulWidget {
  const Decorpage({super.key});

  @override
  State<Decorpage> createState() => _DecorPageState();
}

class _DecorPageState extends State<Decorpage> {
  final List<Map<String, dynamic>> decor = [
    {
      'name': 'Toy Story',
      'price': 360,
      'image': 'assets/images/toyStory.jpeg',
      'rating': 5,
    },
    {
      'name': 'Teddy',
      'price': 275,
      'image': 'assets/images/teddy.jpeg',
      'rating': 4,
    },
    {
      'name': 'Lilac',
      'price': 360,
      'image': 'assets/images/lilac.jpeg',
      'rating': 4,
    },
    {
      'name': 'Gold & Grey',
      'price': 160,
      'image': 'assets/images/goldGrey.jpeg',
      'rating': 5,
    },
    {
      'name': 'Netral',
      'price': 460,
      'image': 'assets/images/netral.jpeg',
      'rating': 4,
    },
    {
      'name': 'White & Brown',
      'price': 375,
      'image': 'assets/images/brownWhite.jpeg',
      'rating': 4,
    },
    {
      'name': 'Maroon',
      'price': 275,
      'image': 'assets/images/maroon.jpeg',
      'rating': 5,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Need Help Box
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFA888B5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Text bagian kiri
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Need decor help?",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Rubik",
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Ask our designer for ideas!",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontFamily: "Rubik",
                        ),
                      ),
                    ],
                  ),
                  // Icon kalender di kanan
                  Padding(
                    padding: EdgeInsets.only(top: 15),
                    child: Icon(
                      Icons.calendar_month_outlined,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Grid Kategori
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              child: GridView.count(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 0.8,
                children: [
                  // ==== ALL ====
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Catalogg(),
                        ),
                      );
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: const Color(0xFFA888B5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.all(8),
                          child: SvgPicture.asset(
                            "assets/icons/lain.svg",
                            width: 20,
                            height: 20,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "All",
                          style: TextStyle(
                            fontSize: 13,
                            fontFamily: "Rubik",
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ==== BOUQUET ====
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Weddingpage(),
                        ),
                      );
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            "assets/images/wedding.jpeg",
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "Wedding",
                          style: TextStyle(
                            fontSize: 13,
                            fontFamily: "Rubik",
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ==== TABLE ====
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Birthdaypage(),
                        ),
                      );
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            "assets/images/birthday.jpeg",
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "Birthday",
                          style: TextStyle(
                            fontSize: 13,
                            fontFamily: "Rubik",
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ==== AISLE ====
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Engagementpage(),
                        ),
                      );
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            "assets/images/engagement.jpeg",
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "Engagement",
                          style: TextStyle(
                            fontSize: 13,
                            fontFamily: "Rubik",
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Popularity Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 14),
                const Text(
                  "Top Decoration",
                  style: TextStyle(
                    fontSize: 24,
                    fontFamily: "Rubik",
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 237,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: decor.length,
                    itemBuilder: (context, index) {
                      final product = decor[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Catalogdetail(
                                name: product['name'],
                                price: product['price'],
                                image: product['image'],
                              ),
                            ),
                          );
                        },
                        child: Container(
                          width: 311,
                          margin: const EdgeInsets.only(right: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 12,
                              left: 12,
                              right: 12,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    product['image'],
                                    height: 149,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 5),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            product['name'],
                                            style: const TextStyle(
                                              color: Color(0xFFA888B5),
                                              fontSize: 22,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: 1,
                                            ),
                                          ),
                                          Row(
                                            children: List.generate(5, (i) {
                                              return Icon(
                                                Icons.star,
                                                color: i < product['rating']
                                                    ? Colors.amber
                                                    : Colors.grey[300],
                                                size: 20,
                                              );
                                            }),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        "\$${product['price']}",
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
