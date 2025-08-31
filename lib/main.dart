import 'package:ams/features/auth/login/view/login_view.dart';
import 'package:ams/shared/packages/packages.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,

      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'AMS',
          theme: AppTheme.lightTheme,
          home: child,
        );
      },
      child: LoginView(),
    );
  }
}
