import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const LoginScreen());
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(), 
    body: formulario(context));
  }
}

Widget formulario(BuildContext context) {
  TextEditingController correo = TextEditingController();
  TextEditingController contrasenia = TextEditingController();

  return Center(
    child: SizedBox(
      width: 320,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: correo,
            decoration: InputDecoration(
              labelText: 'Correo electrónico',
              hintText: 'Ingrese su correo',
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 15),

          TextField(
            controller: contrasenia,
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Contraseña',
              hintText: 'Ingrese su contraseña',
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 20),

          FilledButton(onPressed: () => login(correo.text,contrasenia.text,context,),child: Text("Login"),)
        ],
      ),
    ),
  );
}

Future<void> login(String correo, contrasenia, BuildContext context) async {
  try {
  final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
    email: correo,
    password: contrasenia,
  );
  
  Navigator.pushNamed(context, '/guardar');
} on FirebaseAuthException catch (e) {
  if (e.code == 'weak-password') {
    print('The password provided is too weak.');
  } else if (e.code == 'email-already-in-use') {
    print('The account already exists for that email.');
  }
} catch (e) {
  print(e);
}
}