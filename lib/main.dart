import 'package:app_fire/screens/guardarScreen.dart';
import 'package:app_fire/screens/listarScreen.dart';
import 'package:app_fire/screens/loginScreen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(const AppFire());
}

class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      initialRoute: '/leer',

      routes: {
        '/': (context)=> LoginScreen(),
        '/guardar': (context)=> GuardarScreen(),
        '/leer': (context)=> ListarScreen(),
      },
    );

  }
}


