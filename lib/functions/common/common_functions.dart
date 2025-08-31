import 'package:ams/shared/packages/packages.dart';

class CommonFunctions {
  navigate({required Widget destination, required BuildContext context}) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (context) => destination),
    );
  }

  navigatePush({required Widget destination, required BuildContext context}) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(builder: (context) => destination),
    );
  }

  getBack({required BuildContext context}) {
    Navigator.pop(context);
  }
}
