class SubjectModel {
  final String id;
  final String name;
  final String stageId;

  SubjectModel({required this.id, required this.name, required this.stageId});

  factory SubjectModel.fromMap(String id, Map<String, dynamic> map) {
    return SubjectModel(
      id: id,
      name: map['name'] ?? '',
      stageId: map['stageId'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'stageId': stageId};
  }
}
