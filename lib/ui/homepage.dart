import 'package:flutter/material.dart';
import '../models/game_data.dart';
import 'detailpage.dart';

class HomePage extends StatefulWidget {
  final String userValue;

  const HomePage({super.key, required this.userValue});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String searchGame = '';

  @override
  Widget build(BuildContext context) {
    final filteredList = gameList.where((game) {  
      return game.title.toLowerCase().contains(searchGame.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(right: 10),
        title: Text('Welcome, ${widget.userValue}!', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
        actions: [Icon(Icons.account_circle, size: 50)],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: TextField(
              onChanged: (value) {
                    setState(() {
                      searchGame = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: filteredList.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(gameID: filteredList[index].id)));
                  },
                  child: Card(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                          child: Image.asset(
                            'assets/${filteredList[index].id}.jpg',
                            width: double.infinity,  
                            height: 150,            
                            fit: BoxFit.cover,  
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(filteredList[index].title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                              Text('${filteredList[index].releaseDate} - ${filteredList[index].studio}', style: TextStyle(fontSize: 14, color: Colors.grey),),
                              Text(filteredList[index].description, maxLines: 2, overflow: TextOverflow.ellipsis,),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}