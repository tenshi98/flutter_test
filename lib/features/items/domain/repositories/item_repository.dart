import '../entities/item_entity.dart';

abstract class ItemRepository {
  Future<List<ItemEntity>> getItems({
    String? query,
    bool? option1,
    bool? option2,
    bool? option3,
  });
  Future<ItemEntity> createItem(ItemEntity item);
  Future<ItemEntity> updateItem(ItemEntity item);
  Future<void> deleteItem(int id);
}
