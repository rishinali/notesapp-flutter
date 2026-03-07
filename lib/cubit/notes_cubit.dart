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
        .get()
        .then((snapshot) {
          final notes = snapshot.docs
              .map((document) => Note.fromJson(document.data()))
              .toList();
          emit(NotesUiStateSuccess(notes));
        })
        .onError((_, _) {
          emit(NotesUiStateFailure());
        });
  }
}
