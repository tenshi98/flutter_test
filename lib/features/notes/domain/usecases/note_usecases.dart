import '../entities/note_entity.dart';
import '../repositories/note_repository.dart';

class GetNotesUseCase {
  final NoteRepository repository;
  GetNotesUseCase(this.repository);
  Future<List<NoteEntity>> call() => repository.getNotes();
}

class CreateNoteUseCase {
  final NoteRepository repository;
  CreateNoteUseCase(this.repository);
  Future<NoteEntity> call(NoteEntity note) => repository.createNote(note);
}

class UpdateNoteUseCase {
  final NoteRepository repository;
  UpdateNoteUseCase(this.repository);
  Future<NoteEntity> call(NoteEntity note) => repository.updateNote(note);
}

class DeleteNoteUseCase {
  final NoteRepository repository;
  DeleteNoteUseCase(this.repository);
  Future<void> call(int id) => repository.deleteNote(id);
}
