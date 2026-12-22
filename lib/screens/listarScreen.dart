import 'package:material_ui/material_ui.dart';
import 'package:firebase_database/firebase_database.dart';

class ListarScreen extends StatelessWidget {
  const ListarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(), body: lista());
  }
}

//Leer desde Firebase
Future<List> leer() async {
  final snapshot = await FirebaseDatabase.instance.ref("dinosaurios/").get();

  if (!snapshot.exists) {
    return [];
  }

  return snapshot.children.map((dinosaurio) {
    final data = Map.from(dinosaurio.value as Map);

    return {
      'id': dinosaurio.key,
      'nombre': data['nombre'],
      'peso': data['peso'],
    };
  }).toList();
}

Widget lista() {
  return FutureBuilder(
    future: leer(),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final data = snapshot.data!;

        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final dinosaurio = data[index];

            return Card(
              child: ListTile(
                title: Text(dinosaurio['nombre']),
                trailing: Text(dinosaurio['peso'].toString()),
                leading: Text(dinosaurio['id']),
                onTap: () => eliminar(dinosaurio['id'], context),
              ),
            );
          },
        );
      } else {
        return Center(child: CircularProgressIndicator());
      }
    },
  );
}

Future<void> eliminar(id, context) async {
  final DatabaseReference ref = FirebaseDatabase.instance.ref(
    'dinosaurios/$id',
  );

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text("ADVERTENCIA"),
      content: Text("Deseas elimar este elemento?"),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text("No")),

        FilledButton.icon(
          onPressed: () async{
            await ref.remove();
            Navigator.pop(context);
            },
          label: Text("Aceptar"),
          icon: Icon(Icons.delete),
        ),
      ],
    ),
  );
}
