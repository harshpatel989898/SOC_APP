import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:schepper/Screen/MainHome/HomeView.dart';
import 'package:schepper/Screen/loginScreen/loginBinding.dart';
import 'package:schepper/Screen/loginScreen/loginView.dart';
import 'package:schepper/Screen/registerScreen/registerBinding.dart';
import 'package:schepper/Screen/registerScreen/registerView.dart';
import 'package:schepper/utility/ColorCode.dart';
import 'package:schepper/utility/RouteInfo.dart';
import 'package:schepper/utility/Utils.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          enableLog: true,
          theme: ThemeData(
            colorScheme: ColorScheme.light(
              primary: Utils.getColor(ColorCode.orange),
            ),
          ),
          getPages: [
            GetPage(
              name: RouteInfo.loginScreen,
              page: () =>  LoginScreen(),
              binding: LoginBinding(),
            ),
            GetPage(
              name: RouteInfo.registerScreen,
              page: () =>  RegisterView(),
              binding: RegisterBinding(),
            ),
            GetPage(
              name: RouteInfo.homeScreen,
              page: () =>  HomeScreen(),
            ),
          ],
          // Set your starting screen here
          initialRoute: RouteInfo.loginScreen,
        );
      },
    );
  }
}
