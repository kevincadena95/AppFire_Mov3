import 'package:app_fire/screens/guardarScreen.dart';
import 'package:app_fire/screens/listarScreen.dart';
import 'package:app_fire/screens/loginScreen.dart';
import 'package:app_fire/screens/registroScreen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  
  await Supabase.initialize(
    url: 'https://avwrqwsnngvclonxduum.supabase.co',
    publishableKey: 'sb_publishable_uhYq44PJ6PY7HXAknX2bkQ_pwFGnJht',
  );

  runApp(const AppFire());
}

final supabase = Supabase.instance.client;

class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      initialRoute: '/leer',

      routes: {
        '/': (context)=> LoginScreen(),
        '/guardar': (context)=> GuardarScreen(),
        '/registro': (context)=> RegistroScreen(),
        '/leer': (context)=> ListarScreen(),
      },
    );

  }
}

