// ignore_for_file: constant_identifier_names

import 'package:ekhtibarati/app/bindings/initial_binding.dart';
import 'package:ekhtibarati/app/views/exam_view.dart';
import 'package:ekhtibarati/app/views/home_view.dart';
import 'package:ekhtibarati/app/views/subject_select_view.dart';
import 'package:get/get.dart';

class AppRoutes {
  //  الصفحات
  static const HOME = '/home';
  static const SUBJECT_SELECT = '/subject-select';
  static const EXAM_TYPE = '/exam-type';

  // تعريف كل الصفحات مع Binding
  static final routes = [
    GetPage(name: HOME, page: () => HomeView(), binding: InitialBinding()),
    GetPage(
      name: SUBJECT_SELECT,
      page: () =>
          SubjectSelectView(stageId: ''), // stageId سيتم تمريره عند التنقل
      binding: InitialBinding(),
    ),
    GetPage(
      name: EXAM_TYPE,
      page: () => ExamView(answerUrl: '', examImageUrl: ''),
      binding: InitialBinding(),
    ),
  ];
}
