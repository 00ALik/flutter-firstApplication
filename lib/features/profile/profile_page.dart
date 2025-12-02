import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/routing/route_names.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: FilledButton(
          onPressed: () => context.go(RoutePaths.home),
          child: Text('Profile Page'),
        ),
      ),
    );
  }
}
