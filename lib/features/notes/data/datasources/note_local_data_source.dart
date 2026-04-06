import 'package:hive_flutter/hive_flutter.dart';
import '../models/note_model.dart';

abstract class NoteLocalDataSource {
  Future<List<NoteModel>> getNotes();
  Future<NoteModel> createNote(NoteModel note);
  Future<NoteModel> updateNote(NoteModel note);
  Future<void> deleteNote(int id);
}

class NoteLocalDataSourceImpl implements NoteLocalDataSource {
  final Box<NoteModel> _box;

  NoteLocalDataSourceImpl(this._box);

  @override
  Future<List<NoteModel>> getNotes() async {
    final notes = _box.values.toList();
    notes.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return notes;
  }

  @override
  Future<NoteModel> createNote(NoteModel note) async {
    final key = await _box.add(note);
    final savedNote = NoteModel(
      hiveId: key,
      title: note.title,
      content: note.content,
      createdAt: note.createdAt,
    );
    await _box.put(key, savedNote);
    return savedNote;
  }

  @override
  Future<NoteModel> updateNote(NoteModel note) async {
    if (note.id != null) {
      await _box.put(note.id!, note);
    }
    return note;
  }

  @override
  Future<void> deleteNote(int id) async {
    await _box.delete(id);
  }
}
