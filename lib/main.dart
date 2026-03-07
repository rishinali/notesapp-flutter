import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/notes_cubit.dart';
import 'pages/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initializes FirebaseApp instance with the given parameters
  await Firebase.initializeApp(
    options: FirebaseOptions(
        apiKey: 'AIzaSyAWO3gFoknz4XEusHAfDKrX_2UkbE5VJGQ',
        appId: '1:648935266750:android:7201bd9fcae03b80f9c1ef',
        messagingSenderId: '',
        projectId: 'note-2k24',
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => NotesCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'NotesApp',
        theme: ThemeData(
            colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginPage(),
    ),);
  }
}
