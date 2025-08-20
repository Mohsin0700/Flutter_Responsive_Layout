import 'package:flutter/material.dart';

class ResponsiveGridLayout extends StatefulWidget {
  const ResponsiveGridLayout({super.key});

  @override
  State<ResponsiveGridLayout> createState() => _ResponsiveGridLayoutState();
}

class _ResponsiveGridLayoutState extends State<ResponsiveGridLayout> {
  late int crossAxisCount;
  @override
  Widget build(BuildContext context) {
    final double screenSize = MediaQuery.of(context).size.width;
    if (screenSize >= 600) {
      crossAxisCount = 5;
    } else {
      crossAxisCount = 2;
    }
    print('Screen Size::::::::::::::::::::::::: $screenSize');
    return Scaffold(
      body: Padding(
        key: const Key('grid'),
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: 10,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            return Container(color: Colors.greenAccent);
          },
        ),
      ),
    );
  }
}
