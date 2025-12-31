import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class OpacityChange extends GetxController {



  RxList<String> fruitList= ["Apple", "Mango", "Papaya"].obs;
  RxList favList = [].obs;
  RxDouble opacity = .4.obs;
  RxBool notStatus = false.obs;

  setOpacity(double value){
    opacity.value = value;

  }

  setNotStatus(bool status){
    notStatus.value = status;
    Get.isDarkMode?Get.changeThemeMode(ThemeMode.light):Get.changeThemeMode(ThemeMode.dark);

  }

  addToFav(String value){
    favList.add(value);
  }

  removeFromFav(String value){
    favList.remove(value);
  }


}

class imagePicker extends GetxController {

  RxString imagePath = "".obs;

  Future getImage()async{
    final ImagePicker _picker = ImagePicker();
    final image = await _picker.pickImage(source: ImageSource.gallery);
    if(image!=null){
      imagePath.value = image.path.toString();
    }


  }
}

class LoginController extends GetxController {

  final emailController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;

}