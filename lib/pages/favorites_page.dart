import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../utils/data_loader.dart';
import 'contact_view.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  List<String> favNumbers = [];
  List<Contact> allContacts = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadEverything();
  }

  Future<void> loadEverything() async {
    final contacts = await DataLoader.loadAllContacts();
    final favs = await DataLoader.loadFavorites();
    setState(() {
      allContacts = contacts;
      favNumbers = favs;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final favContacts = allContacts.where((c) => favNumbers.contains(c.number)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('المفضلة',)),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : favContacts.isEmpty
          ? const Center(child: Text('لم يتم إضافة ارقام مفضله بعد يمكنك إضافة رقم من السجل عبر النجمة.'))
          : ListView.builder(
        itemCount: favContacts.length,
        itemBuilder: (context, index) {
          final c = favContacts[index];
          return ListTile(
            leading: CircleAvatar(child: Text(c.name.isNotEmpty ? c.name[0] : '?')),
            title: Text(c.name),
            subtitle: Text(c.number),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ContactViewPage(contact: c))),
          );
        },
      ),
    );
  }
}
