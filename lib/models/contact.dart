// نموذج جهة اتصال
class Contact {
  final String name;
  final String number;
  final String? note;

  Contact({required this.name, required this.number, this.note});

  factory Contact.fromJson(Map<String, dynamic> json) {
    return Contact(
      name: json['name'] ?? '',
      number: json['number'] ?? '',
      note: json['note'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'number': number,
    'note': note ?? '',
  };
}
