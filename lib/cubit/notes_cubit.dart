import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/note.dart';
import '../utils/firebase_service.dart';
import 'notes_ui_state.dart';

class NotesCubit extends Cubit<NotesUiState> {
  NotesCubit() : super(NotesUiStateInitial());

  void fetchNotes() {
    emit(NotesUiStateLoading());

    FirebaseService.firestoreDb
        .collection('notes')
        // Order the fetching data based on timestamp
        .orderBy('timestamp')
        .get()
        .then((snapshot) {
          final notes = snapshot.docs.map((document) {
            final map = document.data();
            map['id'] = document.id;
            return Note.fromJson(map);
          }).toList();
          emit(NotesUiStateSuccess(notes));
        })
        .onError((_, _) {
          emit(NotesUiStateFailure());
        });
  }

  void addNote(Map<String, dynamic> noteMap) {
    FirebaseService.firestoreDb
        .collection('notes')
        .add(noteMap)
        .then((_) {
          // We are fetching the list of notes again up on success
          fetchNotes();
        })
        .onError((_, _) {});
  }

  void deleteNote(String noteId) {
    FirebaseService.firestoreDb
        .collection('notes')
        // Fetch the document reference using the id
        .doc(noteId)
        .delete()
        .then((_) {
          fetchNotes();
        })
        .onError((_, _) {});
  }
}
