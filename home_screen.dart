import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _counter = 0;

  TextStyle estilofuente30 = const TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.bold,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Mi Contador"), elevation: 3),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Numero de Clicks", style: estilofuente30),
          Text('$_counter',style: estilofuente30),
        ],
      ),
    ),
    floatingActionButton: Row(
      mainAxisAlignment: MainAxisAlignment.end,

      children: [
        FloatingActionButton(onPressed: (){
          setState(() {
            (_counter>0)?_counter--:0;
          });
        },
        child: Text('-'),
        ),
        SizedBox(width: 10),
        FloatingActionButton(onPressed: (){
          setState(() {
            _counter=0;
          });
        },
        child: Icon(Icons.refresh),
        ),
        SizedBox(width: 10),
        FloatingActionButton(onPressed: (){setState(() {
          _counter++;
        });
        },
        child: Icon(Icons.add),
        )
         ],
        ),
        );
  }
}
