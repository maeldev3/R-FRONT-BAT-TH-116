// form_validation.dart
import 'package:automoto/screens/annonce/controller/controllers.dart';
import 'package:fluttertoast/fluttertoast.dart';

bool validateField(String controllerName, String message) {
  final controller = FormControllers.getController(controllerName)?.text;
  if (controller == null || controller.isEmpty) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
    return false;
  }
  return true;
}

void showToastMessage(String message) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
  );
}
