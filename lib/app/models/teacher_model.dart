class TeacherModel {
  final String id;
  final String name;
  final String subject; // المادة الخاصة بالأستاذ

  TeacherModel({required this.id, required this.name, required this.subject});

  factory TeacherModel.fromMap(String id, Map<String, dynamic> map) {
    return TeacherModel(
      id: id,
      name: map['name'] ?? '',
      subject: map['subject'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'subject': subject};
  }
}
