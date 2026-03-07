import '../models/note.dart';

sealed class NotesUiState {}

class NotesUiStateInitial extends NotesUiState {}

class NotesUiStateLoading extends NotesUiState {}

class NotesUiStateSuccess extends NotesUiState {
  NotesUiStateSuccess(this.notes);

  final List<Note> notes;
}

class NotesUiStateFailure extends NotesUiState {}
