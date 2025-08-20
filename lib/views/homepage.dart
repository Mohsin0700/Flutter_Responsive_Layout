import 'package:flutter/material.dart';
import 'package:layout_in_depth/views/exp_wdgt.dart';
import 'package:layout_in_depth/views/res_grid.dart';
import 'package:layout_in_depth/views/responsive_layout.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,

        title: Text('Homepage', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ExpWdgt()),
                );
              },
              child: Text("Expanded Widget uses"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(Colors.amberAccent),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResponsiveGridLayout(),
                  ),
                );
              },
              child: Text("Responsive Grid Layout Manual"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(
                  Colors.deepOrangeAccent,
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ResponsiveLayout()),
                );
              },
              child: Text("Responsive Layout Manual"),
            ),
          ],
        ),
      ),
    );
  }
}
