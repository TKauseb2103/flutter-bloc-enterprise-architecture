import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/logging/logger.dart';
import '../bloc/auth_bloc.dart';
import 'auth_text_field.dart';
import 'auth_button.dart';

/// Login form widget containing email, password and submit button
class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthError) {
          AppLogger.error('Login error: ${state.message}');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        } else if (state is AuthAuthenticated) {
          AppLogger.info('User authenticated successfully');
          Navigator.of(context).pushReplacementNamed('/home');
        }
      },
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: AppConstants.largePadding),

            // Email field
            AuthTextField(
              controller: _emailController,
              focusNode: _emailFocusNode,
              labelText: 'Email',
              hintText: 'Enter your email',
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              prefixIcon: Icons.email_outlined,
              validator: _validateEmail,
              onChanged: (value) {
                context.read<AuthBloc>().add(EmailChanged(value));
              },
              onFieldSubmitted: (_) {
                _passwordFocusNode.requestFocus();
              },
            ),

            const SizedBox(height: AppConstants.defaultPadding),

            // Password field
            AuthTextField(
              controller: _passwordController,
              focusNode: _passwordFocusNode,
              labelText: 'Password',
              hintText: 'Enter your password',
              obscureText: true,
              textInputAction: TextInputAction.done,
              prefixIcon: Icons.lock_outlined,
              validator: _validatePassword,
              onChanged: (value) {
                context.read<AuthBloc>().add(PasswordChanged(value));
              },
              onFieldSubmitted: (_) {
                _onLoginPressed();
              },
            ),

            const SizedBox(height: AppConstants.largePadding),

            // Login button
            BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                final isLoading = state is AuthLoading;

                return AuthButton(
                  text: 'Login',
                  isLoading: isLoading,
                  onPressed: isLoading ? null : _onLoginPressed,
                );
              },
            ),

            const SizedBox(height: AppConstants.defaultPadding),

            // Forgot password
            TextButton(
              onPressed: () {
                // TODO: Navigate to forgot password
                AppLogger.info('Forgot password pressed');
              },
              child: const Text('Forgot Password?'),
            ),
          ],
        ),
      ),
    );
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!RegExp(AppConstants.emailPattern).hasMatch(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < AppConstants.passwordMinLength) {
      return 'Password must be at least ${AppConstants.passwordMinLength} characters';
    }
    return null;
  }

  void _onLoginPressed() {
    if (_formKey.currentState?.validate() ?? false) {
      AppLogger.info('Login form validated, submitting...');
      context.read<AuthBloc>().add(
            LoginRequested(
              email: _emailController.text.trim(),
              password: _passwordController.text,
            ),
          );
    } else {
      AppLogger.warning('Login form validation failed');
    }
  }
}
