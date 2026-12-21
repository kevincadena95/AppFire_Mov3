import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const GuardarScreen());
}

class GuardarScreen extends StatelessWidget {
  const GuardarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(), 
    body: formularioG());
  }
}


Widget formularioG() {
  
  TextEditingController id = TextEditingController();
  TextEditingController nombre = TextEditingController();
  TextEditingController peso = TextEditingController();

  return Column(
    children: [
      TextField(controller: id),
      TextField(controller: nombre),
      TextField(controller: peso),

      ElevatedButton(onPressed: (){}, child: Text("Guardar"))
    ],
  );
}