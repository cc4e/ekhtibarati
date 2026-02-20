class ExamModel {
  final String id;
  final String subjectId;
  final String stageId;
  final String type; // نوع الامتحان: "comprehensive", "by_chapter", "by_topic"
  final String title; // عنوان الامتحان
  final String imageUrl; // رابط الصورة أو المسار في Firebase Storage
  final String answerUrl; // رابط الإجابة على التليجرام

  ExamModel({
    required this.id,
    required this.subjectId,
    required this.stageId,
    required this.type,
    required this.title,
    required this.imageUrl,
    required this.answerUrl,
  });

  factory ExamModel.fromMap(String id, Map<String, dynamic> map) {
    return ExamModel(
      id: id,
      subjectId: map['subjectId'] ?? '',
      stageId: map['stageId'] ?? '',
      type: map['type'] ?? '',
      title: map['title'] ?? 'اختبار',
      imageUrl: map['imageUrl'] ?? '',
      answerUrl: map['answerUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'subjectId': subjectId,
      'stageId': stageId,
      'type': type,
      'title': title,
      'imageUrl': imageUrl,
      'answerUrl': answerUrl,
    };
  }
}
