import 'package:flutter/material.dart';
import '../../domain/entities/note_entity.dart';
import '../../domain/usecases/note_usecases.dart';

enum NoteState { initial, loading, loaded, error }

class NoteProvider extends ChangeNotifier {
  final GetNotesUseCase getNotesUseCase;
  final CreateNoteUseCase createNoteUseCase;
  final UpdateNoteUseCase updateNoteUseCase;
  final DeleteNoteUseCase deleteNoteUseCase;

  NoteProvider({
    required this.getNotesUseCase,
    required this.createNoteUseCase,
    required this.updateNoteUseCase,
    required this.deleteNoteUseCase,
  });

  NoteState _state = NoteState.initial;
  NoteState get state => _state;

  List<NoteEntity> _notes = [];
  List<NoteEntity> get notes => _notes;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> loadNotes() async {
    _state = NoteState.loading;
    notifyListeners();

    try {
      _notes = await getNotesUseCase();
      _state = NoteState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _state = NoteState.error;
    }
    notifyListeners();
  }

  Future<bool> createNote(String title, String content) async {
    try {
      final newNote = NoteEntity(
        title: title,
        content: content,
        createdAt: DateTime.now(),
      );
      final createdNote = await createNoteUseCase(newNote);
      _notes.insert(0, createdNote);
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateNote(NoteEntity note) async {
    try {
      final updatedNote = await updateNoteUseCase(note);
      final index = _notes.indexWhere((n) => n.id == note.id);
      if (index != -1) {
        _notes[index] = updatedNote;
        notifyListeners();
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteNote(int id) async {
    try {
      await deleteNoteUseCase(id);
      _notes.removeWhere((n) => n.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }
}
