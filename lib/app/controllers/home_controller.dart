import 'package:ekhtibarati/app/models/stage_model.dart';
import 'package:ekhtibarati/app/services/firebase_service.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class HomeController extends GetxController {
  var stages = <StageModel>[].obs;
  var isLoading = false.obs;
  final FirebaseService _service = FirebaseService();

  @override
  void onInit() {
    super.onInit();
    loadStages();
  }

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
