import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        children: [

          ListTile(
            title: const Text('فريق التطوير'),
            subtitle: const Text('Software Engineer فدعق & حسين'),
          ),
          ListTile(
            title: const Text('البريد للتواصل'),
            subtitle: const Text('fadaqxq@gmail.com'),
            onTap: () {},
          ),
          ListTile(
            title: const Text('المظهر'),
            subtitle: const Text('داكن (افتراضي)'),
            onTap: () {},
          ),
          ListTile(
            title: const Text('اللغة'),
            subtitle: const Text('العربية'),
            onTap: () {},
          ),
          ListTile(
            title: const Text('اتفاقية الاستخدام'),
            onTap: () {
              showDialog(context: context, builder: (_) => AlertDialog(
                title: const Text('اتفاقية الاستخدام'),
                content: const Text('تكتب بعد الانتهاء'
                    ''),
                actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('حسناً'))],
              ));
            },
          ),
          ListTile(
            title: const Text('إصدار'),
            subtitle: const Text('2025.12.5'),
          ),
        ],
      ),
    );
  }
}
