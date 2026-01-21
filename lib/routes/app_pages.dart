import 'package:get/get.dart';
import '../presentation/views/auth/login_view.dart';
import '../presentation/views/auth/register_view.dart';
import '../presentation/views/home/home_view.dart';
import '../presentation/views/profile/cv_view.dart';
import '../presentation/views/family/family_view.dart';
import '../presentation/views/profile/edit_cv_view.dart';

class AppPages {
  static const INITIAL = '/login';

  static final routes = [
    GetPage(name: '/login', page: () => LoginView()),
    GetPage(name: '/register', page: () => RegisterView()),
    GetPage(name: '/home', page: () => HomeView()),
    GetPage(name: '/cv', page: () => CVView()),
    GetPage(name: '/edit-cv', page: () => EditCvView()),
    GetPage(name: '/family', page: () => FamilyView()),
  ];
}