import 'package:app_fire/screens/guardarScreen.dart';
import 'package:app_fire/screens/loginScreen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const AppFire());
}

class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      initialRoute: '/',

      routes: {
        '/': (context)=> LoginScreen(),
        '/guardar': (context)=> GuardarScreen(),
      },
    );

  }
}

