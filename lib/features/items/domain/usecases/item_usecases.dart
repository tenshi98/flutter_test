import '../entities/item_entity.dart';
import '../repositories/item_repository.dart';

class GetItemsUseCase {
  final ItemRepository repository;

  GetItemsUseCase(this.repository);

  Future<List<ItemEntity>> call({
    String? query,
    bool? option1,
    bool? option2,
    bool? option3,
  }) {
    return repository.getItems(
      query: query,
      option1: option1,
      option2: option2,
      option3: option3,
    );
  }
}

class CreateItemUseCase {
  final ItemRepository repository;
  CreateItemUseCase(this.repository);
  Future<ItemEntity> call(ItemEntity item) => repository.createItem(item);
}

class UpdateItemUseCase {
  final ItemRepository repository;
  UpdateItemUseCase(this.repository);
  Future<ItemEntity> call(ItemEntity item) => repository.updateItem(item);
}

class DeleteItemUseCase {
  final ItemRepository repository;
  DeleteItemUseCase(this.repository);
  Future<void> call(int id) => repository.deleteItem(id);
}
