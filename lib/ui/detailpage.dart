import 'package:flutter/material.dart';
import '../models/game_data.dart';

class DetailPage extends StatefulWidget {
  final int gameID;
  const DetailPage({super.key, required this.gameID});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isLiked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset(
            'assets/${widget.gameID}.jpg',
            width: double.infinity,
            height: 250,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(gameList[widget.gameID].title, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
                Text('${gameList[widget.gameID].studio} - ${gameList[widget.gameID].releaseDate}', style: TextStyle(fontSize: 16, color: Colors.grey)),
                Text(gameList[widget.gameID].description,style: TextStyle(fontSize: 16),),

                IconButton(
                  icon: Icon(
                    isLiked ? Icons.thumb_up : Icons.thumb_up_alt,
                    color: isLiked ? Colors.blue : Colors.grey,
                    size: 32,
                  ),
                  onPressed: () {
                    setState(() {
                      isLiked = !isLiked;
                    });
                  },
                ),
              ],
            ),
          ),
        ]
      ),
    );
  }
}