import '../../domain/entities/item_entity.dart';
import '../../domain/repositories/item_repository.dart';
import '../datasources/item_remote_data_source.dart';
import '../models/item_model.dart';
import '../../../../core/error/failures.dart';

class ItemRepositoryImpl implements ItemRepository {
  final ItemRemoteDataSource remoteDataSource;

  ItemRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ItemEntity>> getItems({
    String? query,
    bool? option1,
    bool? option2,
    bool? option3,
  }) async {
    try {
      return await remoteDataSource.getItems();
    } on ServerFailure {
      rethrow;
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<ItemEntity> createItem(ItemEntity item) async {
    try {
      final itemModel = ItemModel(
        id: item.id,
        title: item.title,
        body: item.body,
        userId: item.userId,
      );
      return await remoteDataSource.createItem(itemModel);
    } on ServerFailure {
      rethrow;
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<ItemEntity> updateItem(ItemEntity item) async {
    try {
      final itemModel = ItemModel(
        id: item.id,
        title: item.title,
        body: item.body,
        userId: item.userId,
      );
      return await remoteDataSource.updateItem(itemModel);
    } on ServerFailure {
      rethrow;
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> deleteItem(int id) async {
    try {
      await remoteDataSource.deleteItem(id);
    } on ServerFailure {
      rethrow;
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
