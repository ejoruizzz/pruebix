import "package:flutter/material.dart";
import 'clima.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  void _mensaje(String message) {
    final snackBar = SnackBar(
      content: Text(message),
      action: SnackBarAction(label: 'undo', onPressed: () {}),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
children: [
  const DrawerHeader(
    decoration: BoxDecoration(color: Colors.blue),
    child: Text("Menu principal"),
  ),
  ListTile(
    title: const Text('Item 1'),
    onTap: () {
      _mensaje("Hola soy el item 1");
    },
  ),
  ListTile(
    title: const Text('Item 2'),
    onTap: () {
      _mensaje("Hola soy el item 2");
    },
  ),
  ListTile(
    title: const Text('Clima'),
    leading: const Icon(Icons.cloud),
    onTap: () {
      Navigator.pop(context);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Clima()),
      );
    },
  ),
],

          ),
        ),

        appBar: AppBar(
          title: const Text("Menu drawer"),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.directions_car)),
              Tab(icon: Icon(Icons.directions_transit)),
              Tab(icon: Icon(Icons.directions_bike)),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Column(
              children: [
                Icon(Icons.directions_car),
                Text("Aqui puedo poner el contenido"),
                ListTile(
                  leading: Icon(Icons.directions_car),
                  trailing: Icon(Icons.safety_check),
                  title: Text('list title with red background'),
                  subtitle: Text('yo soy un subtitulo'),
                  tileColor: Colors.amber,
                ),
              ],
            ),
            Icon(Icons.directions_transit),
            Icon(Icons.directions_bike),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            final snackBar = SnackBar(
              content: const Text('Hola! Soy un Snackbar!'),
              action: SnackBarAction(label: 'undo', onPressed: () {}),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
