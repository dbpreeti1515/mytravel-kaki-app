import 'package:flutter/material.dart';

class DiscoverScreen extends StatelessWidget {
   const DiscoverScreen({
    super.key,
   });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Center(
        child: Text('Discover Screen'),
      ),
    );
  }
}

