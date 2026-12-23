import 'package:app_fire/main.dart';
import 'package:material_ui/material_ui.dart';

class ListarScreen extends StatelessWidget {
  const ListarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(), 
    body: lista(),
    );
  }
}

//funcion que lee datos
Future<List> leerSupabase() async {
  final data = await supabase
  .from('dinosaurio')
  .select();

  return data;
}

//WIDGET LISTAR
Widget lista(){
  return FutureBuilder(future: leerSupabase(), builder:(context, snapshot) {
    if(snapshot.hasData){
      final data = snapshot.data!;

      return ListView.builder(itemCount: data.length, itemBuilder:(context, index) {
        final dinosaurio = data[index];

        return Card(
          child: ListTile(
            title: Text(dinosaurio['nombre']),
            trailing: IconButton.filled(
            onPressed: ()=> eliminar(dinosaurio['id']), 
            icon: Icon(Icons.delete_forever)),
          
          ),
        );
      },);

    }else{
      return CircularProgressIndicator();
    }
  },);
}


Future<void> eliminar(String id) async {
  
  await supabase
  .from('dinosaurio')
  .delete()
  .eq('id', id);


}