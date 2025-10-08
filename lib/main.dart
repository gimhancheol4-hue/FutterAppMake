import 'package:flutter/material.dart';
import 'screen/chatroom.dart'; // chatroom.dart import

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '무전기 채팅',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}

// 메인 화면: 채팅방 목록
class HomePage extends StatelessWidget {
  final List<String> chatRooms = ["친구와 채팅"]; // 나중에 여러 방 가능

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('무전기 메인')),
      body: ListView.builder(
        itemCount: chatRooms.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(chatRooms[index]),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {
              // 채팅방 화면으로 이동
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => chatroom(roomName: chatRooms[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
