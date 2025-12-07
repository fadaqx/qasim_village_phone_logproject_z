import 'package:flutter/material.dart';
import '../models/contact.dart';
import 'package:flutter/services.dart';

class ContactViewPage extends StatelessWidget {
  final Contact contact;
  const ContactViewPage({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(contact.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(radius: 40, child: Text(contact.name.isNotEmpty ? contact.name[0] : '?')),
            const SizedBox(height: 16),
            Text(contact.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(contact.number, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: contact.number));
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم نسخ الرقم')));
              },
              icon: const Icon(Icons.copy),
              label: const Text('نسخ الرقم'),
            ),
            const SizedBox(height: 8),
            // زر الاتصال هنا فقط واجهة؛ لتفعيل الاتصال استخدم url_launcher لاحقاً
            ElevatedButton.icon(
              onPressed: () {
                // يمكنك فتح الاتصال باستخدام url_launcher later
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('زر الاتصال (غير مفعل)')));
              },
              icon: const Icon(Icons.call),
              label: const Text('اتصال'),
            ),
          ],
        ),
      ),
    );
  }
}
