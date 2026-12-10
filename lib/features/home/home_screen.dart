import 'package:flutter/material.dart';
import '../../core/widgets/app_background.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: AppBackground(
          showGardenDecorations: true,
          child: Center(child: Text('Little Learners')),
        ),
      ),
    );
  }
}
