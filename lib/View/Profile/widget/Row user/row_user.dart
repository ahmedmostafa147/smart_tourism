import 'package:flutter/material.dart';

class RowUser extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.0,
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(
            color: Colors.teal, width: 2.0, style: BorderStyle.solid),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25.0,
            backgroundImage: AssetImage('assets/images/default_user.png'),
            backgroundColor: Theme.of(context).primaryColor,
          ),
          SizedBox(width: 15.0),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'First Name',
                style: TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Last Name',
                style: TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Spacer(),
          _buildLocationContainer(context),
        ],
      ),
    );
  }

  Widget _buildLocationContainer(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(
            color: Colors.teal, width: 2.0, style: BorderStyle.solid),
      ),
      child: Row(
        children: const [
          Icon(
            Icons.pin_drop_outlined,
            color: Colors.black,
          ),
          SizedBox(width: 5.0),
          Text(
            'Location',
            style: TextStyle(fontSize: 16.0),
          ),
          Icon(
            Icons.keyboard_arrow_down,
            color: Colors.black,
          ),
        ],
      ),
    );
  }
}
