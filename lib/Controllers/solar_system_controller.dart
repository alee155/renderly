
import 'package:get/get.dart';

class SolarSystemController extends GetxController {
  var animationSpeed = 1.0.obs;
  var earthRotationSpeed = 1.0.obs;
  var moonRotationSpeed = 1.0.obs;
  var zoom = 1.0.obs;

  void updateAnimationSpeed(double value) {
    animationSpeed.value = value;
    update();
  }

  void updateEarthSpeed(double value) {
    earthRotationSpeed.value = value;
    update();
  }

  void updateMoonSpeed(double value) {
    moonRotationSpeed.value = value;
    update();
  }

  void updateZoom(double value) {
    zoom.value = value;
    update();
  }
}
