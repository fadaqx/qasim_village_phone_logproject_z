import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../utils/data_loader.dart';
import 'contact_view.dart';

class ContactsPage extends StatefulWidget {
  const ContactsPage({super.key});

  @override
  State<ContactsPage> createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage> {
  List<Contact> _contacts = [];
  List<Contact> _filtered = [];
  List<String> _favorites = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final contacts = await DataLoader.loadAllContacts();
    final favs = await DataLoader.loadFavorites();
    setState(() {
      _contacts = contacts;
      _filtered = contacts;
      _favorites = favs;
      _loading = false;
    });
  }

  void toggleFavorite(String number) {
    setState(() {
      if (_favorites.contains(number)) {
        _favorites.remove(number);
      } else {
        _favorites.add(number);
      }
      DataLoader.saveFavorites(_favorites); // حفظ دائم
    });
  }

  void search(String q) {
    final term = q.trim();
    if (term.isEmpty) {
      setState(() => _filtered = List.from(_contacts));
    } else {
      setState(() {
        _filtered = _contacts.where((c) =>
        c.name.contains(term) || c.number.contains(term)
        ).toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('السجل',style: TextStyle(fontWeight: FontWeight.bold),),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () { load(); },
          )
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'ابحث باسم أو رقم',
                border: OutlineInputBorder(),
              ),
              onChanged: search,
            ),
          ),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('لا توجد نتائج'))
                : ListView.builder(
              itemCount: _filtered.length,
              itemBuilder: (context, index) {
                final c = _filtered[index];
                final isFav = _favorites.contains(c.number);
                return ListTile(
                  leading: CircleAvatar(child: Text(c.name.isNotEmpty ? c.name[0] : '?')),
                  title: Text(c.name),
                  subtitle: Text(c.number),
                  trailing: IconButton(
                    icon: Icon(isFav ? Icons.star : Icons.star_border, color: isFav ? Colors.amber : null),
                    onPressed: () => toggleFavorite(c.number),
                  ),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => ContactViewPage(contact: c)));
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
