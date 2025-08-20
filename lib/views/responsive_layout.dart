import 'package:flutter/material.dart';

class ResponsiveLayout extends StatefulWidget {
  const ResponsiveLayout({super.key});

  @override
  State<ResponsiveLayout> createState() => _ResponsiveLayoutState();
}

class _ResponsiveLayoutState extends State<ResponsiveLayout> {
  @override
  Widget build(BuildContext context) {
    final MediaQueryData mediaQuery = MediaQuery.of(context);
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (mediaQuery.orientation == Orientation.portrait) {
            return _buildPotraitLayout();
          } else {
            return _buildLandscapeLayout();
          }
        },
      ),
    );
  }
}

Widget _buildPotraitLayout() {
  return Center(
    child: Container(
      color: Colors.red,
      child: Text("This is a portrait layout"),
    ),
  );
}

Widget _buildLandscapeLayout() {
  return Center(
    child: Container(
      color: Colors.green,
      child: Text("This is a landscape layout"),
    ),
  );
}
