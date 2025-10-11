import 'package:florist/acessoriesPage.dart';
import 'package:florist/aislePage.dart';
import 'package:florist/buketPage.dart';
import 'package:florist/tablePage.dart';
import 'package:flutter/material.dart';

class Catalogg extends StatefulWidget {
  const Catalogg({super.key});

  @override
  State<Catalogg> createState() => _CatalogState();
}

class _CatalogState extends State<Catalogg> {
  final List<Map<String, dynamic>> item = [
    {'image': 'assets/images/buket.png', 'title': 'Bouquet'},
    {'image': 'assets/images/table.jpg', 'title': 'Table'},
    {'image': 'assets/images/aisle.jpg', 'title': 'Aisle'},
    {'image': 'assets/images/accesories.jpg', 'title': 'Accessories'},
  ];

  void _navigateToPage(String title) {
    Widget page;

    switch (title) {
      case 'Bouquet':
        page = const Buketpage();
        break;
      case 'Table':
        page = const Tablepage();
        break;
      case 'Aisle':
        page = const Aislepage();
        break;
      case 'Accessories':
        page = const Accessoriespage();
        break;
      default:
        page = const Scaffold(body: Center(child: Text("Page not found")));
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      appBar: AppBar(
        title: const Text(
          "Catalog",
          style: TextStyle(
            fontFamily: "Rubik",
            fontSize: 24,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: ListView.builder(
          itemCount: item.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () => _navigateToPage(item[index]['title']),
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        item[index]['image'],
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      item[index]['title'],
                      style: const TextStyle(
                        fontFamily: "Rubik",
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
