import 'package:material_ui/material_ui.dart';
import 'package:firebase_database/firebase_database.dart';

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

      ElevatedButton(onPressed: ()=> guardar(id.text, nombre.text, peso.text), child: Text("Guardar"))
    ],
  );
}

Future<void> guardar( id,  nombre,  peso) async {
  final DatabaseReference ref =
      FirebaseDatabase.instance.ref('dinosaurios/$id');

  await ref.set({
    'nombre': nombre,
    'peso': peso,
  });
}

