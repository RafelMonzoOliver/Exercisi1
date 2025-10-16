import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int contador = 0;

  _incrementar(){
    setState(() {
      contador++;
    });
  }

  _reduir(){
    setState(() {
      if(contador > 0){
        contador--;
      }
    });
  }

  _reset(){
    setState(() {
      contador = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: [
              Text("Comptador", style: Theme.of(context).textTheme.headlineMedium,),
              Text("${contador}",style: Theme.of(context).textTheme.headlineMedium,),
            ]
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 10,),
              FloatingActionButton(onPressed: (_reset),child: Text("0"),),
              Expanded(child: Container()),
              FloatingActionButton(onPressed: (_incrementar),child: Text("+"),),
              FloatingActionButton(onPressed: (_reduir),child: Text("-"),),

            ],
          )
        ],
      ),
    );
  }
}