import 'package:flutter/material.dart';
import 'contacts_page.dart';
import 'favorites_page.dart';
import 'important_page.dart';
import 'settings_page.dart';
import 'add_contact_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // دالة لبناء زر يشبه الصورة المنشورة
  Widget homeButton({
    required BuildContext context,
    required String title,
    required String assetImageName,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 120,
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: AssetImage('assets/images/$assetImageName'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.45), // طبقة غامقة لإظهار النص
              BlendMode.darken,
            ),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
            shadows: [Shadow(blurRadius: 2, offset: Offset(0,1))],
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar يمكنك تخصيصه
      appBar: AppBar(
        title: const Text('دليل هاتف منطقة قسم',
          style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: Colors.black26,
        //centerTitle: true,

        centerTitle: false,
        leading: IconButton( // الزاوية اليسرى
          icon: const Icon(Icons.settings),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsPage()),
            );
          },
          tooltip: 'الإعدادات',
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ContactsPage()),
              );
            },
            tooltip: 'البحث في السجل',
          ),
        ],

      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            homeButton(
              context: context,
              title: 'السجل',
              assetImageName: 'a.jpg',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ContactsPage()),
              ),
            ),
            homeButton(
              context: context,
              title: 'الأرقام المهمة',
              assetImageName: 'b.jpg',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ImportantPage()),
              ),
            ),
            homeButton(
              context: context,
              title: 'المفضلة',
              assetImageName: 'c.jpg',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesPage()),
              ),
            ),
            homeButton(
              context: context,
              title: 'إضافة رقم',
              assetImageName: 'd.jpg',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddContactPage()),
              ),
            ),
            homeButton(
              context: context,
              title: 'الإعدادات',
              assetImageName: 'e.jpg',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsPage()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
