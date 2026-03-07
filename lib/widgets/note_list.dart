import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/notes_cubit.dart';
import '../cubit/notes_ui_state.dart';
import '../models/note.dart';
import '../pages/add_update_note_page.dart';

class NoteList extends StatefulWidget {
  const NoteList({super.key});

  @override
  State<NoteList> createState() => _NoteListState();
}

class _NoteListState extends State<NoteList> {
  @override
  void initState() {
    super.initState();

    context.read<NotesCubit>().fetchNotes();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesCubit, NotesUiState>(builder: (context, state) {
      return switch (state) {
        NotesUiStateLoading() => _loadingWidget(),
        NotesUiStateSuccess() => _noteList(state.notes),
        NotesUiStateFailure() => _failureWidget(),
        _ => _failureWidget(),
      };
    });
  }

  Widget _loadingWidget() {
    return Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _noteList(List<Note> notes) {
    return ListView.builder(
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final note = notes[index];
        return ListTile(
          title: Text(note.title!),
          subtitle: Text(note.description ?? 'No description'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    AddUpdateNotePage(
                      title: note.title,
                      description: note.description,
                    ),
              ),
            );
          },
          trailing: IconButton(
            onPressed: () {
              context.read<NotesCubit>().deleteNote(note.id!);
            },
            icon: Icon(Icons.delete),
          ),
        );
      },
    );
  }

  Widget _failureWidget() {
    return Center(
      child: Text('Something went wrong!'),
    );
  }
}
