import 'package:flutter/material.dart';

class CallsList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage("https://placekitten.com/203/203"),
          ),
          title: Text("سارة محمد"),
          subtitle: Row(
            children: [
              Icon(Icons.call_received, size: 15, color: Colors.red),
              SizedBox(width: 5),
              Text("10 minutes ago"),
            ],
          ),
          trailing: Icon(Icons.call),
        ),
        // Add more call items
      ],
    );
  }
}