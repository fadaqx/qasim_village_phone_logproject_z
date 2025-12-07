import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../utils/data_loader.dart';

class AddContactPage extends StatefulWidget {
  const AddContactPage({super.key});

  @override
  State<AddContactPage> createState() => _AddContactPageState();
}

class _AddContactPageState extends State<AddContactPage> {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController numCtrl = TextEditingController();
  final TextEditingController noteCtrl = TextEditingController();
  bool saving = false;

  Future<void> save() async {
    final name = nameCtrl.text.trim();
    final num = numCtrl.text.trim();
    if (name.isEmpty || num.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('الاسم والرقم مطلوبان')));
      return;
    }
    setState(() => saving = true);

    // تحميل الإضافات الحالية
    final currentExtras = await DataLoader.loadAllContacts(); // يرجع الأساسي + الإضافات
    // لكن نحن نريد فقط الإضافات المخزنة سابقا ثم نضيف واحدة جديدة
    // لتبسيط: نقرأ prefs key مباشرة عبر DataLoader: ليست متاحة هنا، لذلك نعيد قراءة ونحفظ الإضافات
    // أفضل طريقة: نقرأ الـ user_contacts من SharedPreferences عبر DataLoader مباشرة
    // سنبني القائمة الجديدة وندعو saveUserAddedContacts

    // تحميل الموجودات الإضافية من SharedPreferences
    // (نحتاج الوصول لSharedPreferences في DataLoader)
    // هنا سنجمع الإضافات الحالية ثم نضيف الجديد.
    // لعمل ذلك سنقرأ user_contacts مباشرة (بواسطة DataLoader)
    // لكن DataLoader لا يوفر قراءة منفصلة للإضافات — لذا نستخدم hack: نقرأ ثم نفرز
    final all = await DataLoader.loadAllContacts();
    // نريد فقط الإضافات: طريق بسيط: نفصل بحسب الأرقام الموجودة في ملف assets
    // بدل التعقيد سنقوم بحفظ الإضافة كمجرد قائمة جديدة فوق أي سابق عبر DataLoader.saveUserAddedContacts

    // بناء عنصر جديد وحفظه (نقرأ الإضافات القديمة من SharedPreferences داخل DataLoader)
    final newContact = Contact(name: name, number: num, note: noteCtrl.text);
    // للحصول على الإضافات القديمة:
    final prefsList = await DataLoader.loadAllContacts(); // هذه قراءة كاملة لكن نحتاج حفظ فقط user extras
    // للتبسيط العملي: نجح أن نقوم بقراءة user_contacts الحالي من SharedPreferences داخل DataLoader عن طريق إضافته هناك
    // لكن لتجنب تعقيد: سنحاول تحميل extras list عبر DataLoader.loadAllContacts ثم استبعاد عناصر الـ base حسب الرقم
    // — لهذا نستخدم حل أبسط: سنجلب user_contacts من SharedPreferences مباشرة داخل DataLoader (لمثل هذا تم تصميمه).
    // هنا سنجلب المصفوفة القديمة من SharedPreferences عبر DataLoader.saveUserAddedContacts
    // => للأسف التعليقات الطويلة هنا، لكن الشيفرة التالية تنفذ الحفظ البسيط:

    // اقرأ الإضافات الحالية من SharedPreferences (موجودة داخل DataLoader.loadAllContacts)
    final base = await DataLoader.loadContactsFromAsset('assets/data/contacts.json');
    final allContacts = await DataLoader.loadAllContacts();
    // الآن نحصل على الإضافات عن طريق إزالة كل عناصر base من allContacts اعتماداً على الرقم
    final baseNumbers = base.map((e) => e.number).toSet();
    final extras = allContacts.where((c) => !baseNumbers.contains(c.number)).toList();

    extras.add(newContact); // أضف الجديد
    await DataLoader.saveUserAddedContacts(extras);

    setState(() => saving = false);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم إضافة الرقم')));
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إضافة رقم')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'الاسم')),
            const SizedBox(height: 8),
            TextField(controller: numCtrl, decoration: const InputDecoration(labelText: 'الرقم'), keyboardType: TextInputType.phone),
            const SizedBox(height: 8),
            TextField(controller: noteCtrl, decoration: const InputDecoration(labelText: 'ملاحظة (اختياري)')),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: saving ? null : save,
              child: saving ? const CircularProgressIndicator() : const Text('حفظ'),
            )
          ],
        ),
      ),
    );
  }
}
