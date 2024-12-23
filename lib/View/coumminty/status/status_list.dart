import 'package:flutter/material.dart';

class StatusList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.grey,
                width: 2,
              ),
            ),
            child: CircleAvatar(
              backgroundImage: NetworkImage("https://placekitten.com/202/202"),
            ),
          ),
          title: Text("My Status"),
          subtitle: Text("Tap to add status update"),
        ),
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            "Recent updates",
            style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
          ),
        ),
        // Add status items here
      ],
    );
  }
}