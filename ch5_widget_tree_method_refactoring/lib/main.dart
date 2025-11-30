import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: MethodTreePage()));

class MethodTreePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task 2: Method Refactoring')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              children: <Widget>[
                _buildHorizontalRow(), // Method Call
                Padding(padding: EdgeInsets.all(16.0)),
                _buildRowAndColumn(),  // Method Call
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Method 1: Simple Row
  Row _buildHorizontalRow() {
    return Row(
      children: <Widget>[
        Container(color: Colors.yellow, height: 40.0, width: 40.0),
        Padding(padding: EdgeInsets.all(16.0)),
        Expanded(
          child: Container(color: Colors.amber, height: 40.0, width: 40.0),
        ),
        Padding(padding: EdgeInsets.all(16.0)),
        Container(color: Colors.brown, height: 40.0, width: 40.0),
      ],
    );
  }

  // Method 2: Column with Stack inside
  Row _buildRowAndColumn() {
    return Row(
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(color: Colors.yellow, height: 60.0, width: 60.0),
            Padding(padding: EdgeInsets.all(16.0)),
            Container(color: Colors.amber, height: 40.0, width: 40.0),
            Padding(padding: EdgeInsets.all(16.0)),
            Container(color: Colors.brown, height: 20.0, width: 20.0),
            Divider(),
            _buildRowAndStack(), // Nested Method Call
            Divider(),
            Text('End of the Line'),
          ],
        ),
      ],
    );
  }

  // Method 3: Stack logic separated
  Row _buildRowAndStack() {
    return Row(
      children: <Widget>[
        CircleAvatar(
          backgroundColor: Colors.lightGreen,
          radius: 100.0,
          child: Stack(
            children: <Widget>[
              Container(height: 100.0, width: 100.0, color: Colors.yellow),
              Container(height: 60.0, width: 60.0, color: Colors.amber),
              Container(height: 40.0, width: 40.0, color: Colors.brown),
            ],
          ),
        ),
      ],
    );
  }
}