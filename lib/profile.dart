import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "My Profile",
          style: TextStyle(
            fontFamily: "Rubik",
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            // FOTO + NAMA + BUTTON EDIT
            Column(
              children: [
                Stack(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage("assets/images/jeno.jpeg"),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.white,
                        child: const Icon(
                          Icons.camera_alt,
                          size: 18,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  "Lee Jeno",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    fontFamily: "Rubik",
                  ),
                ),
                const Text(
                  "@jenoooleeeee",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    fontFamily: "Rubik",
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFA888B5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 10,
                    ),
                  ),
                  child: const Text(
                    "Edit Profile",
                    style: TextStyle(
                      fontFamily: "Rubik", 
                      fontSize: 14,
                      color: Colors.white,
                      ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // DAFTAR MENU
            Column(
              children: const [
                ProfileItem(icon: Icons.favorite_border, text: "Favourites"),
                ProfileItem(icon: Icons.language, text: "Language"),
                ProfileItem(icon: Icons.location_on_outlined, text: "Location"),
                ProfileItem(
                  icon: Icons.subscriptions_outlined,
                  text: "Subscription",
                ),
                Divider(height: 25),
                ProfileItem(
                  icon: Icons.cleaning_services_outlined,
                  text: "Clear cache",
                ),
                ProfileItem(icon: Icons.history, text: "Clear history"),
                Divider(height: 25),
                ProfileItem(
                  icon: Icons.logout,
                  text: "Log out",
                  isLogout: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// WIDGET MENU LIST
class ProfileItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isLogout;

  const ProfileItem({
    super.key,
    required this.icon,
    required this.text,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: isLogout ? Colors.red : Colors.black),
      title: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          fontFamily: "Rubik",
          color: isLogout ? Colors.red : Colors.black,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.grey,
      ),
      onTap: () {},
    );
  }
}
