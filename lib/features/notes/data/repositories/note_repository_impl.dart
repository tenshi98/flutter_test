import '../../domain/entities/note_entity.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/note_local_data_source.dart';
import '../models/note_model.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NoteLocalDataSource localDataSource;

  NoteRepositoryImpl({required this.localDataSource});

  @override
  Future<List<NoteEntity>> getNotes() async {
    return await localDataSource.getNotes();
  }

  @override
  Future<NoteEntity> createNote(NoteEntity note) async {
    final noteModel = NoteModel(
      title: note.title,
      content: note.content,
      createdAt: note.createdAt,
    );
    return await localDataSource.createNote(noteModel);
  }

  @override
  Future<NoteEntity> updateNote(NoteEntity note) async {
    final noteModel = NoteModel(
      hiveId: note.id,
      title: note.title,
      content: note.content,
      createdAt: note.createdAt,
    );
    return await localDataSource.updateNote(noteModel);
  }

  @override
  Future<void> deleteNote(int id) async {
    await localDataSource.deleteNote(id);
  }
}
