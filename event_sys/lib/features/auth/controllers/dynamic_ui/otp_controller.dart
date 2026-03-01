import 'dart:developer';

import 'package:get/get.dart';
import 'package:otp_resend_timer/otp_resend_timer.dart';

class OtpController extends GetxController {
  late OtpResendTimerController otpController;

  late RxInt remainingTime;

  void start() {
    otpController.start();
  }

  void stop() {
    otpController.stop();
  }

  void reset() {
    otpController.reset();
  }

  @override
  void onInit() {
    super.onInit();
    otpController = OtpResendTimerController(initialTime: (10));
    remainingTime = otpController.remainingTime.obs;
    otpController.timeStream.listen((time) {
      remainingTime.value = time;
      log(remainingTime.value as String);
    });
  }
}