import 'package:flutter/material.dart';

import '../utils/firebase_service.dart';
import '../widgets/note_list.dart';
import 'add_update_note_page.dart';
import 'login_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notes'),
        elevation: 8.0,
        actions: [
          IconButton(
            onPressed: () {
              _signOut(context);
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: NoteList(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (_) => AddUpdateNotePage()));
        },
        child: Icon(Icons.add),
      ),
    );
  }

  void _signOut(BuildContext context) async {
    await FirebaseService.signOut();
    // Navigated to LoginPage once the SignOut is complete
    if (!context.mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginPage()),
    );
  }
}
