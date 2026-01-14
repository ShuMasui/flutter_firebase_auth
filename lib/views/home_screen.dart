import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_auth/providers/auth_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  static final String path = '/home';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final User? user = ref
        .watch(authStateProvider)
        .when(data: (d) => d, error: (e, s) => null, loading: () => null);

    final String? displayName = user?.displayName;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('SigninUser : $displayName'),
            SizedBox(height: 30),
            SizedBox(
              width: 200,
              child: ElevatedButton(
                onPressed: () =>
                    ref.watch(authViewModelProvider.notifier).signOut(),
                child: Text('サインアウト'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
