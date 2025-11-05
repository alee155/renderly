import 'package:camera/camera.dart';
import 'package:get/get.dart';

class CameraControllerX extends GetxController {
  CameraController? _controller;
  Future<void>? _initializeControllerFuture;
  var isFlashOn = false.obs;
  var isCameraInitialized = false.obs;
  var errorMessage = ''.obs;
  var isBottomNavVisible = false.obs;
  var capturedImages = <XFile>[].obs;

  CameraController? get controller => _controller;

  @override
  void onInit() {
    super.onInit();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        errorMessage.value = "No cameras available";
        return;
      }

      final firstCamera = cameras.first;
      _controller = CameraController(firstCamera, ResolutionPreset.high);
      _initializeControllerFuture = _controller!.initialize().then((_) {
        isCameraInitialized.value = true;
      });
    } catch (e) {
      errorMessage.value = "Failed to initialize camera: ${e.toString()}";
    }
  }

  void toggleFlash() async {
    if (_controller == null || !isCameraInitialized.value) return;
    try {
      if (_controller!.value.flashMode == FlashMode.off) {
        await _controller!.setFlashMode(FlashMode.torch);
        isFlashOn.value = true;
      } else {
        await _controller!.setFlashMode(FlashMode.off);
        isFlashOn.value = false;
      }
    } catch (e) {
      errorMessage.value = "Failed to toggle flash: ${e.toString()}";
    }
  }

  Future<void> captureImage() async {
    if (!isCameraInitialized.value) return;

    if (capturedImages.length >= 3) {
      Get.snackbar("Limit Reached", "You can only add up to 3 images.",
          backgroundColor: Get.theme.primaryColor,
          colorText: Get.theme.colorScheme.onPrimary);
      return;
    }

    try {
      final XFile picture = await _controller!.takePicture();
      capturedImages.add(picture);
      isBottomNavVisible.value = true;
    } catch (e) {
      errorMessage.value = "Failed to capture image: ${e.toString()}";
    }
  }

  void removeImage(int index) {
    capturedImages.removeAt(index);
    if (capturedImages.isEmpty) {
      isBottomNavVisible.value = false;
    }
  }

  @override
  void onClose() {
    _controller?.dispose();
    super.onClose();
  }
}
