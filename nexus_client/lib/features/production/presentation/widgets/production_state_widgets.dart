import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ProductionLoadingWidget extends StatelessWidget {
  const ProductionLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}

class ProductionEmptyWidget extends StatelessWidget {
  const ProductionEmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset('assets/lotties/empty_state.json'),
          const SizedBox(height: 16),
          const Text('هیچ رکوردی یافت نشد.'),
        ],
      ),
    );
  }
}

class ProductionErrorWidget extends StatelessWidget {
  final String message;

  const ProductionErrorWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset('assets/lotties/alert.json'),
          const SizedBox(height: 16),
          Text(message, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
