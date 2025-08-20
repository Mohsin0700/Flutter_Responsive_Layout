import 'package:flutter/material.dart';

class ExpWdgt extends StatelessWidget {
  const ExpWdgt({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // By default if we place an empty container in the body, it will occupy the whole screen.
      // But when we place any child, it will take the size of the child until we set the height.
      body: Container(
        height: 200,
        width: 500,
        color: Colors.redAccent,
        child: Row(
          children: <Widget>[
            Container(color: Colors.lime, width: 50, height: 50),
            Expanded(
              flex: 2,
              child: Container(color: Colors.lightBlue[100], height: 50),
            ),
            Expanded(flex: 1, child: Container(color: Colors.blue, height: 50)),
          ],
        ),
      ),
    );
  }
}
