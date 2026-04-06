import 'package:hive/hive.dart';
import '../../domain/entities/note_entity.dart';

part 'note_model.g.dart';

@HiveType(typeId: 0)
class NoteModel extends NoteEntity {
  @HiveField(0)
  final int? hiveId;

  @override
  @HiveField(1)
  final String title;

  @override
  @HiveField(2)
  final String content;

  @override
  @HiveField(3)
  final DateTime createdAt;

  NoteModel({
    this.hiveId,
    required this.title,
    required this.content,
    required this.createdAt,
  }) : super(id: hiveId, title: title, content: content, createdAt: createdAt);

  factory NoteModel.fromEntity(NoteEntity entity) {
    return NoteModel(
      hiveId: entity.id,
      title: entity.title,
      content: entity.content,
      createdAt: entity.createdAt,
    );
  }
}
