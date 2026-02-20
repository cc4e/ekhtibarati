import 'package:get/get.dart';
import '../models/stage_model.dart';
import '../services/firebase_service.dart';

class StageController extends GetxController {
  final FirebaseService _service = FirebaseService();
  var stages = <StageModel>[].obs;
  var isLoading = false.obs;

  void loadStages() async {
    try {
      isLoading(true);
      final data = await _service.getStages();
      stages.assignAll(data);
    } finally {
      isLoading(false);
    }
  }
}
