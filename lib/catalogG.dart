import 'package:florist/acessoriesPage.dart';
import 'package:florist/aislePage.dart';
import 'package:florist/birthday.dart';
import 'package:florist/buketPage.dart';
import 'package:florist/dress.dart';
import 'package:florist/engagement.dart';
import 'package:florist/frame.dart';
import 'package:florist/shirt.dart';
import 'package:florist/souvenir.dart';
import 'package:florist/tablePage.dart';
import 'package:florist/wedding.dart';
import 'package:flutter/material.dart';

class Catalogg extends StatefulWidget {
  const Catalogg({super.key});

  @override
  State<Catalogg> createState() => _CatalogState();
}

class _CatalogState extends State<Catalogg> {
  final Map<String, List<Map<String, dynamic>>> categories = {
    'Wedding': [
      {'image': 'assets/images/buket.png', 'title': 'Bouquet'},
      {'image': 'assets/images/table.jpg', 'title': 'Table'},
      {'image': 'assets/images/aisle.jpg', 'title': 'Aisle'},
      {'image': 'assets/images/accesories.jpg', 'title': 'Accessories'},
    ],
    'Decor': [
      {'image': 'assets/images/wedding.jpeg', 'title': 'Wedding'},
      {'image': 'assets/images/birthday.jpeg', 'title': 'Birthday'},
      {'image': 'assets/images/engagement.jpeg', 'title': 'Engagement'},
    ],
    'Gift': [
      {'image': 'assets/images/souvenir.jpeg', 'title': 'Souvenir'},
      {'image': 'assets/images/dress.jpeg', 'title': 'Dress'},
      {'image': 'assets/images/frame.jpeg', 'title': 'Frame'},
      {'image': 'assets/images/shirt.jpeg', 'title': 'Shirt'},
    ],
  };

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
      case 'Wedding':
        page = const Weddingpage();
        break;
      case 'Birthday':
        page = const Birthdaypage();
        break;
      case 'Engagement':
        page = const Engagementpage();
        break;
      case 'Souvenir':
        page = const Souvenirpage();
        break;
      case 'Dress':
        page = const Dresspage();
        break;
      case 'Frame':
        page = const Framepage();
        break;
      case 'Shirt':
        page = const Shirtpage();
        break;
      default:
        page = Scaffold(body: Center(child: Text("$title page not found")));
    }

    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  Widget _buildCatalogItem(Map<String, dynamic> item) {
    return GestureDetector(
      onTap: () => _navigateToPage(item['title']),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                item['image'],
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              item['title'],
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7EFFF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);

          },
        ),

        title: const Text(
          "Catalog",
          style: TextStyle(
            fontFamily: "Rubik",
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: ListView(
          children: categories.entries.map((entry) { //mengubah setiap kategori menjadi widget tampilan
            final categoryName = entry.key; //ambil nama kategorinya
            final items = entry.value; //ambil daftar item yang ada di kategori tsb

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                Text(
                  categoryName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    fontFamily: "Rubik",
                    color: Color(0xFFA888B5),
                  ),
                ),
                const SizedBox(height: 8),
                ...items.map((item) => _buildCatalogItem(item)).toList(),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
