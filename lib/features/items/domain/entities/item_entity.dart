class ItemEntity {
  final int id;
  final String title;
  final String body;
  final int userId;

  ItemEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.userId,
  });

  ItemEntity copyWith({
    int? id,
    String? title,
    String? body,
    int? userId,
  }) {
    return ItemEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      userId: userId ?? this.userId,
    );
  }
}
