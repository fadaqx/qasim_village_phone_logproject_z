import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/contact.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DataLoader {
  // قراءة ملف JSON من assets
  static Future<List<Contact>> loadContactsFromAsset(String path) async {
    final jsonString = await rootBundle.loadString(path);
    final List decoded = jsonDecode(jsonString);
    return decoded.map((e) => Contact.fromJson(e)).toList();
  }

  // جلب الأرقام الأساسية مع الأرقام الإضافية المخزنة من المستخدم
  static Future<List<Contact>> loadAllContacts() async {
    // أولاً نحمل من الأصول
    List<Contact> base = await loadContactsFromAsset('assets/data/contacts.json');

    // ثم نحمّل الإضافات من SharedPreferences (مفتاح: 'user_contacts')
    final prefs = await SharedPreferences.getInstance();
    final String? extras = prefs.getString('user_contacts');
    if (extras != null) {
      final List decoded = jsonDecode(extras);
      final extrasList = decoded.map((e) => Contact.fromJson(e)).toList();
      base.addAll(extrasList);
    }

    return base;
  }

  // حفظ قائمة الإضافات الجديدة (لا نلمس ملف assets)
  static Future<void> saveUserAddedContacts(List<Contact> extras) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(extras.map((e) => e.toJson()).toList());
    await prefs.setString('user_contacts', jsonString);
  }

  // المفضلات: نخزّن في SharedPreferences كقائمة أرقام مرمّزة
  static Future<List<String>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? favs = prefs.getStringList('favorites');
    return favs ?? [];
  }

  static Future<void> saveFavorites(List<String> favs) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', favs);
  }

  // تحميل ملفات الأقسام (طوارئ، صحية...) من المسار المعطى
  static Future<List<Contact>> loadSection(String assetPath) async {
    return await loadContactsFromAsset(assetPath);
  }
}
