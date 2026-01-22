import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LoadingWidget extends StatelessWidget {
  final double size;

  const LoadingWidget({super.key, this.size = 50});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Lottie.asset('assets/json/loader.json', width: size, height: size),
    );
  }
}
