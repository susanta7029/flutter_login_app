import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_event.dart';
import '../bloc/login_state.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state.status == LoginStatus.success) {
              Navigator.of(context).pushReplacementNamed('/home');
            } else if (state.status == LoginStatus.failure && state.error != null) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error!)));
            }
          },
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  key: const Key('emailField'),
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    errorText: state.email.isEmpty || state.emailValid ? null : 'Enter a valid email',
                  ),
                  onChanged: (v) => context.read<LoginBloc>().add(LoginEmailChanged(v)),
                ),
                const SizedBox(height: 12),
                TextField(
                  key: const Key('passwordField'),
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    helperText: 'Min 8, 1 upper, 1 lower, 1 digit, 1 symbol',
                    errorMaxLines: 2,
                    errorText: state.password.isEmpty || state.passwordValid ? null : 'Password does not meet policy',
                  ),
                  onChanged: (v) => context.read<LoginBloc>().add(LoginPasswordChanged(v)),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  key: const Key('submitButton'),
                  onPressed: state.status == LoginStatus.submitting
                      ? null
                      : () => context.read<LoginBloc>().add(const LoginSubmitted()),
                  child: Text(
                    state.status == LoginStatus.submitting ? 'Signing in...' : 'Submit',
                    style: GoogleFonts.montserrat(fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 8),
                if (!state.isFormValid && (state.email.isNotEmpty || state.password.isNotEmpty))
                  Text(
                    'Please ensure email is valid and password meets all criteria.',
                    style: TextStyle(color: Colors.red.shade700),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
