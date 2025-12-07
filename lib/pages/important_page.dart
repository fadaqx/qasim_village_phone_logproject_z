import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../utils/data_loader.dart';
import 'contact_view.dart';

class ImportantPage extends StatelessWidget {
  const ImportantPage({super.key});

  Widget sectionButton(BuildContext context, String title, String assetImage, String jsonPath) {
    return InkWell(
      onTap: () async {
        final list = await DataLoader.loadSection(jsonPath);
        Navigator.push(context, MaterialPageRoute(builder: (_) => SectionListPage(title: title, contacts: list)));
      },
      child: Container(
        height: 100,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/$assetImage'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.45), BlendMode.darken),
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الأرقام المهمة')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            sectionButton(context, 'الطوارئ', 'f.jpg', 'assets/data/emergency.json'),
            sectionButton(context, 'المرافق الصحية', 'g.jpg', 'assets/data/health.json'),
            sectionButton(context, 'المدارس', 'h.jpg', 'assets/data/schools.json'),
            sectionButton(context, 'اخرى', 'd.jpg', 'assets/data/services.json'),
          ],
        ),
      ),
    );
  }
}

class SectionListPage extends StatelessWidget {
  final String title;
  final List<Contact> contacts;
  const SectionListPage({super.key, required this.title, required this.contacts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: contacts.isEmpty
          ? const Center(child: Text('لا توجد بيانات'))
          : ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final c = contacts[index];
          return ListTile(
            title: Text(c.name),
            subtitle: Text(c.number),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ContactViewPage(contact: c))),
          );
        },
      ),
    );
  }
}
