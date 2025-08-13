import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'repositories/auth_repository.dart';
import 'repositories/image_repository.dart';
import 'login/bloc/login_bloc.dart';
import 'home/bloc/images_bloc.dart';
import 'login/view/login_page.dart';
import 'home/view/home_page.dart';

void main() {
  runApp(const PicsumApp());
}

class PicsumApp extends StatelessWidget {
  const PicsumApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepo = AuthRepository();
    final imageRepo = ImageRepository();

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authRepo),
        RepositoryProvider.value(value: imageRepo),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => LoginBloc(authRepository: authRepo)),
          BlocProvider(create: (_) => ImagesBloc(imageRepository: imageRepo)),
        ],
        child: MaterialApp(
          title: 'Picsum BLoC App',
          theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
          routes: {
            '/': (_) => const LoginPage(),
            '/home': (_) => const HomePage(),
          },
        ),
      ),
    );
  }
}
