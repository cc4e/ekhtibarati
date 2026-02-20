class StageModel {
  String id;
  String name;
  List<ClassModel> classes;

  StageModel({required this.id, required this.name, required this.classes});

  factory StageModel.fromMap(String id, Map<String, dynamic> map) {
    final classList =
        (map['classes'] as List?)?.map((e) => ClassModel.fromMap(e)).toList() ??
        [];

    return StageModel(id: id, name: map['name'] ?? '', classes: classList);
  }
}

class ClassModel {
  String id;
  String name;

  ClassModel({required this.id, required this.name});

  factory ClassModel.fromMap(Map<String, dynamic> map) {
    return ClassModel(id: map['id'] ?? '', name: map['name'] ?? '');
  }
}
