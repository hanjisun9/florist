import 'package:florist/acessoriesPage.dart';
import 'package:florist/aislePage.dart';
import 'package:florist/buketPage.dart';
import 'package:florist/catalogG.dart';
import 'package:florist/catalogDetail.dart';
import 'package:florist/decorPage.dart';
import 'package:florist/giftPage.dart';
import 'package:florist/profile.dart';
import 'package:florist/tablePage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomePageState();
}

class _HomePageState extends State<Homepage> {
  final List<Map<String, dynamic>> products = [
    {
      'name': 'Spark',
      'price': 90,
      'image': 'assets/images/po-1.jpg',
      'rating': 5,
    },
    {
      'name': 'The Walk',
      'price': 350,
      'image': 'assets/images/po-2.jpg',
      'rating': 4,
    },
    {
      'name': 'Romantic Pink',
      'price': 200,
      'image': 'assets/images/romanticPink.jpeg',
      'rating': 4,
    },
    {
      'name': 'Dreamy Luxury',
      'price': 412,
      'image': 'assets/images/dreamyLuxury.jpeg',
      'rating': 5,
    },
    {
      'name': 'Ivory',
      'price': 276,
      'image': 'assets/images/ivory.jpeg',
      'rating': 4,
    },
    {
      'name': 'Classic Garden',
      'price': 450,
      'image': 'assets/images/classicGarden.jpeg',
      'rating': 4,
    },
    {
      'name': 'Crown',
      'price': 65,
      'image': 'assets/images/crown.jpeg',
      'rating': 5,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // jumlah tab
      child: Scaffold(
        backgroundColor: const Color(0xFFFBFBFB),
        appBar: AppBar(
          backgroundColor: const Color(0xFFFBFBFB),
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'FLORIST',
            style: TextStyle(
              fontSize: 16,
              fontFamily: "Rubik",
              color: Colors.black,
              fontWeight: FontWeight.w600,
              letterSpacing: 4,
            ),
          ),
        ),
        body: Column(
          children: [
            // Welcome + icon
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Welcome!",
                    style: TextStyle(
                      fontFamily: "Rubik",
                      fontSize: 33,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      letterSpacing: 2,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProfilePage(),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.person_outline,
                      color: Colors.black,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),

            // TabBar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TabBar(
                padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.black87,
                indicator: BoxDecoration(
                  color: const Color(0xFFA888B5),
                  borderRadius: BorderRadius.circular(12),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorColor: Colors.transparent,
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(text: "Wedding"),
                  Tab(text: "Decor"),
                  Tab(text: "Gift"),
                ],
              ),
            ),

            // Isi Tab
            Expanded(
              child: TabBarView(
                children: [
                  // TAB WEDDING
                  SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Need Help Box
                        Padding(
                          padding: const EdgeInsets.all(16),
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
                                      "Need help?",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 40,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: "Rubik",
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "Make an appointment or chat with us.",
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
                                  padding: const EdgeInsets.only(top: 15),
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

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: SizedBox(
                            child: GridView.count(
                              crossAxisCount: 5,
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 8,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              childAspectRatio: 0.8,
                              children: [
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
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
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
                                        builder: (context) => const Buketpage(),
                                      ),
                                    );
                                  },
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.asset(
                                          "assets/images/buket.png",
                                          width: 50,
                                          height: 50,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        "Bouquet",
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
                                        builder: (context) => const Tablepage(),
                                      ),
                                    );
                                  },
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image.asset(
                                          "assets/images/table.jpg",
                                          width: 50,
                                          height: 50,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        "Table",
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
                                        builder: (context) => const Aislepage(),
                                      ),
                                    );
                                  },
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image.asset(
                                          "assets/images/aisle.jpg",
                                          width: 50,
                                          height: 50,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        "Aisle",
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontFamily: "Rubik",
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // ==== ACCESSORIES ====
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const Accessoriespage(),
                                      ),
                                    );
                                  },
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image.asset(
                                          "assets/images/accesories.jpg",
                                          width: 50,
                                          height: 50,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        "Accessories",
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

                        //popularity
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start, // biar text rata kiri
                            children: [
                              SizedBox(height: 14), // jarak atas
                              Text(
                                "Popularity",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontFamily: "Rubik",
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1,
                                ),
                              ),
                              SizedBox(height: 12),

                              //List Horizontal
                              SizedBox(
                                height: 237,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: products
                                      .length, //jumlah item diambil dari berapa jumlah product
                                  itemBuilder: (context, index) {
                                    final product = products[index];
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
                                        margin: const EdgeInsets.only(
                                          right: 10,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.1,
                                              ),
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
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(8),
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
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 5,
                                                    ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          product['name'],
                                                          style:
                                                              const TextStyle(
                                                                color: Color(
                                                                  0xFFA888B5,
                                                                ),
                                                                fontSize: 22,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                                letterSpacing:
                                                                    1,
                                                              ),
                                                        ),
                                                        Row(
                                                          children: List.generate(5, (
                                                            i,
                                                          ) {
                                                            return Icon(
                                                              Icons.star,
                                                              color:
                                                                  i <
                                                                      product['rating']
                                                                  ? Colors.amber
                                                                  : Colors
                                                                        .grey[300],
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
                                                        fontWeight:
                                                            FontWeight.w600,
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
                  ),

                  // TAB DECOR
                  const Decorpage(),

                  // TAB GIFT
                  const Giftpage(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
