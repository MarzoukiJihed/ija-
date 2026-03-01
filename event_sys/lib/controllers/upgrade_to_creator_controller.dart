import 'package:event_sys/services/upgrade_to_creator_service.dart';
import 'package:get/get.dart';

class UpgradeToCreatorController extends GetxController{
  final UpgradeToCreatorService upgradeToCreatorService = UpgradeToCreatorService();
  final RxBool isLoading = false.obs;
  final RxBool isSuccess = false.obs;
  final RxBool isWaiting = false.obs;

  Future<void> sendRequest(String reason) async {
    isLoading.value = true;
    try {
      isSuccess.value = await upgradeToCreatorService.send(reason);
    } catch (e) {
      // Handle error
      return;
    } finally {
      isLoading.value = false;
      isWaiting.value = true; // Set waiting state after sending request
    }
  }
}