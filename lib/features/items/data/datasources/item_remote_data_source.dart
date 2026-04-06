import 'package:dio/dio.dart';
import '../models/item_model.dart';
import '../../../../core/error/failures.dart';

abstract class ItemRemoteDataSource {
  Future<List<ItemModel>> getItems();
  Future<ItemModel> createItem(ItemModel item);
  Future<ItemModel> updateItem(ItemModel item);
  Future<void> deleteItem(int id);
}

class ItemRemoteDataSourceImpl implements ItemRemoteDataSource {
  final Dio dio;

  ItemRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<ItemModel>> getItems() async {
    try {
      final response = await dio.get('/posts');
      final List<dynamic> data = response.data;
      return data.map((json) => ItemModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw ServerFailure(e.message ?? 'Server Error');
    }
  }

  @override
  Future<ItemModel> createItem(ItemModel item) async {
    try {
      final response = await dio.post(
        '/posts',
        data: item.toJson(),
      );
      return ItemModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerFailure(e.message ?? 'Server Error');
    }
  }

  @override
  Future<ItemModel> updateItem(ItemModel item) async {
    try {
      final response = await dio.put(
        '/posts/${item.id}',
        data: item.toJson(),
      );
      return ItemModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerFailure(e.message ?? 'Server Error');
    }
  }

  @override
  Future<void> deleteItem(int id) async {
    try {
      await dio.delete('/posts/$id');
    } on DioException catch (e) {
      throw ServerFailure(e.message ?? 'Server Error');
    }
  }
}
