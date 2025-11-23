import 'package:flutter/material.dart';

List<String> colors = ["red", "blue", "green"];



class Label extends StatelessWidget {
  final bool bold;
  final String text;

  const Label(this.text, {super.key, this.bold = false});


  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: (bold ? FontWeight.bold : FontWeight.normal),
      ),
    );
  }
}

class Ex1 extends StatelessWidget {
  const Ex1({super.key});

  List<Widget> getlable(){
    return colors.map((c)=> Text(c)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return 
      Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: ListView(
            children: [
              Label("Method 1: Loop in Array", bold: true),
                for(var i=0 ; i<colors.length;i++)Text('Item: ${colors[i]}'),
              // TODO
              Label("Method 2: Map", bold: true),
                ...colors.map((c)=> Text(c)),
              // TODO
              Label("Method 23: Dedicated Function", bold: true),
                ...getlable(),
              // TODO
            ],
          ),
        ),
      );
    
  }
}