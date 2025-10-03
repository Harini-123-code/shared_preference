// import 'package:calculator/helper/note_model.dart';
// import 'package:calculator/view/calculator.dart';
// import 'package:calculator/view/news_view.dart';
// import 'package:calculator/view/notes_app.dart';
// import 'package:calculator/viewmodel/calculator_provider.dart';
// import 'package:calculator/viewmodel/news_viewmodel.dart';
// import 'package:calculator/viewmodel/notes_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:hive_flutter/adapters.dart';
// import 'package:provider/provider.dart';

// void main() async {
//   // Initialize Hive
//   await Hive.initFlutter();

//   // Register the Note adapter
//   Hive.registerAdapter(NoteAdapter());

//   // Open the Hive box
//   try {
//     await Hive.openBox<Note>('notesBox');
//   } catch (e) {
//     print('Error opening Hive box: $e');
//   }

//   // Run the app with MultiProvider
//   runApp(
//     MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => NotesProvider()),
//         ChangeNotifierProvider(create: (_) => CalculatorProvider()),
//         ChangeNotifierProvider(create:(_)=>NewsProvider()..fetchData())
//       ],
//       child: const MyApp(),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Calculator App',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: const NewsApp(),
//     );
//   }
// }

import 'package:calculator/view/home_shared.dart';
import 'package:calculator/view/shared_preference.dart';
import 'package:calculator/viewmodel/shared_viewmode;.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


void main() {
  void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final authProvider = AuthProvider();
  await authProvider.loaded(); 

  runApp(
    ChangeNotifierProvider(
      create: (_) => authProvider,
    
      child: const MyApp(),
    ),
  );
}

  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: const MyApp(),
      
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Consumer<AuthProvider>(
        builder: (context, auth, _) {
          return auth.islogged ? const HomeScreen() : const LoginScreen();
        },
      ),
    );
  }
}
