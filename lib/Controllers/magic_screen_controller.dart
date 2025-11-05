import 'package:get/get.dart';

class MagicScreenController extends GetxController {
  var isCategoryExpanded = false.obs;
  var isSurfaceExpanded = false.obs;
  var isBackgroundExpanded = false.obs;
  var isLightingExpanded = false.obs;

  var selectedCategory = ''.obs;
  var selectedSurface = ''.obs;
  var selectedBackground = ''.obs;
  var selectedLighting = ''.obs;

  var isBrandNameChecked = false.obs; 
  var selectedAngle = 'Up'.obs; 

  final List<String> angleOptions = [
    'Up',
    'Down',
    'Left',
    'Right',
    'Top-Left',
    'Top-Right',
    'Bottom-Left',
    'Bottom-Right',
  ];

  void toggleCategoryExpansion() {
    isCategoryExpanded.value = !isCategoryExpanded.value;
  }

  void toggleSurfaceExpansion() {
    isSurfaceExpanded.value = !isSurfaceExpanded.value;
  }

  void toggleBackgroundExpansion() {
    isBackgroundExpanded.value = !isBackgroundExpanded.value;
  }

  void toggleLightingExpansion() {
    isLightingExpanded.value = !isLightingExpanded.value;
  }

  void selectItem(String section, String item) {
    switch (section) {
      case 'Category':
        selectedCategory.value = selectedCategory.value == item ? '' : item;
        break;
      case 'Surface':
        selectedSurface.value = selectedSurface.value == item ? '' : item;
        break;
      case 'Background':
        selectedBackground.value = selectedBackground.value == item ? '' : item;
        break;
      case 'Lighting':
        selectedLighting.value = selectedLighting.value == item ? '' : item;
        break;
    }
  }
}
