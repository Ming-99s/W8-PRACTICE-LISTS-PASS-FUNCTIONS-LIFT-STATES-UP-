
import 'package:flutter/material.dart';
import 'data/jokes.dart';
import 'model/joke.dart';
Color appColor = Colors.green[300] as Color;

class FavList extends StatelessWidget {
  const FavList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Box(),
    );
  }
}


class Box extends StatefulWidget {
  const Box({super.key});

  @override
  State<Box> createState() => _BoxState();
}

class _BoxState extends State<Box> {
  int selectIndex = -1;

  void changeIndex(int clickIndex){
    setState(() {
      if(selectIndex == clickIndex){
        selectIndex = -1;
      }
      else{

      selectIndex = clickIndex;
      }

    });
  }



  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: appColor,
          title: const Text("Favorite Jokes"),
        ),
        body: 
          ListView(
            children: [
              ...jokes.entries.map((entry){
                int index = entry.key;
                Joke joke = entry.value ;

                return FavoriteCard(index: index, isSelected: selectIndex == index, onSeleted: changeIndex, title: joke.title, description: joke.description);
              })
            ],
          )

        ),
      );
    
  }
}

class FavoriteCard extends StatelessWidget {
  final int index;
  final bool isSelected;
  final Function(int) onSeleted;
  final String title;
  final String description;
  const FavoriteCard({super.key , required this.index,required this.isSelected,required this.onSeleted,required this.title,required this.description});
  
  Color get color => isSelected ? Colors.red : Colors.grey;
  IconData get icon => isSelected ? Icons.favorite : Icons.favorite_border;

 @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(width: .5, color: Colors.grey),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
           Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                      color: appColor, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10.0),
                Text(description)
              ],
            ),
          ),
          IconButton(
              onPressed:()=> onSeleted(index),
              icon: Icon( icon , color: color,)
            )
        ],
      ),
    );
  }
}


