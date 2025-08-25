import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/logging/logger.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/login_form.dart';

/// Login page for user authentication
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    AppLogger.info('LoginPage built');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        centerTitle: true,
      ),
      body: BlocProvider<AuthBloc>(
        create: (context) => getIt<AuthBloc>(),
        child: const SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: LoginForm(),
          ),
        ),
      ),
    );
  }
}

/// Login page route
class LoginPageRoute extends MaterialPageRoute<void> {
  LoginPageRoute() : super(builder: (context) => const LoginPage());
}
