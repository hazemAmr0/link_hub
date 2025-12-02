
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../../core/helpers/validation_helper.dart';
import '../../core/utils/responsive_utils.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().signIn(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            Navigator.pushReplacementNamed(context, '/home');
          }
        },
        builder: (context, state) {
          return ResponsiveContainer(
            maxWidth: ResponsiveUtils.isMobile(context) ? double.infinity : 400,
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(labelText: 'Email'),
                    validator: ValidationHelper.validateEmail,
                  ),
                  SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context) * 2),
                  TextFormField(
                    controller: _passwordController,
                    decoration: const InputDecoration(labelText: 'Password'),
                    obscureText: true,
                    validator: ValidationHelper.validatePassword,
                  ),
                  SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context) * 3),
                  if (state is AuthLoading)
                    const CircularProgressIndicator()
                  else ...[
                    SizedBox(
                      width: double.infinity,
                      height: ResponsiveUtils.getResponsiveValue(
                        context,
                        mobile: 48.0,
                        tablet: 52.0,
                        desktop: 56.0,
                      ),
                      child: ElevatedButton(
                        onPressed: _onLogin,
                        child: const Text('Login'),
                      ),
                    ),
                    SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context)),
                    TextButton(
                      onPressed: () => Navigator.pushNamed(context, '/register'),
                      child: const Text('Don\'t have an account? Register'),
                    ),
                  ],
                  if (state is AuthFailure)
                    Padding(
                      padding: EdgeInsets.only(top: ResponsiveUtils.getResponsiveSpacing(context) * 2),
                      child: Text(state.error, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
