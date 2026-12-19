import 'package:fintrack/core/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomErrorScreen extends StatelessWidget {
  final Exception? error;
  const CustomErrorScreen({super.key, this.error});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 80, color: Colors.red),
            const Text("Oops! Page Not Found", style: TextStyle(fontSize: 20)),
            TextButton(
              onPressed: () => context.goNamed(RouteNames.splash),
              child: const Text("Back to Safety"),
            ),
          ],
        ),
      ),
    );
  }
}
