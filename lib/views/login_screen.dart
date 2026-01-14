

import 'package:flutter/material.dart';
import 'package:flutter_firebase_auth/providers/auth_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginScreen extends ConsumerWidget {

  static final String path = '/';

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appBar = AppBar(title: Text('Firebase Authentication', style: TextStyle(color: Colors.grey.shade500)), centerTitle: true,);

    final body = Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 50,
            child: Image.asset('assets/web_light_rd_na@3x.png'),
          ),
          SizedBox(
            height: 20,
          ),
          SizedBox(
            width: 200,
            child: IconButton(icon: Image.asset('assets/web_light_rd_SI@3x.png'), onPressed: () => ref.watch(authViewModelProvider.notifier).signInWithGoogle(),)
          ),
          SizedBox(
            height: 20,
          ),
          Text('Secured by Firebase Authentication', style: TextStyle(color: Colors.grey.shade500),),
        ],
      ),
    );

    return Scaffold(appBar: appBar, body: body,);
  }
}