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
    body: formulario());
  }
}

Widget formulario() {
  TextEditingController correo = TextEditingController();
  TextEditingController contrasenia = TextEditingController();

  return Column(
    children: [
      TextField(controller: correo),
      TextField(controller: contrasenia),

      FilledButton(onPressed: (){}, child: Text("Login"))
    ],
  );
}