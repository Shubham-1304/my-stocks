import 'package:flutter/material.dart';

class NoRouteScreen extends StatelessWidget {
  const NoRouteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('No Route'),
        backgroundColor: Colors.red,
      ),
      body: const Center(child: Text('No Route Found'),),
    );
  }
}
