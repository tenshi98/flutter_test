import 'package:flutter/material.dart';
import '../../domain/entities/item_entity.dart';
import '../../domain/usecases/item_usecases.dart';
import '../../../../core/error/failures.dart';

enum ItemState { initial, loading, loaded, error }

class ItemProvider extends ChangeNotifier {
  final GetItemsUseCase getItemsUseCase;
  final CreateItemUseCase createItemUseCase;
  final UpdateItemUseCase updateItemUseCase;
  final DeleteItemUseCase deleteItemUseCase;

  ItemProvider({
    required this.getItemsUseCase,
    required this.createItemUseCase,
    required this.updateItemUseCase,
    required this.deleteItemUseCase,
  });

  ItemState _state = ItemState.initial;
  ItemState get state => _state;

  List<ItemEntity> _items = [];
  List<ItemEntity> get items => _items;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> loadItems({
    String? query,
    bool? option1,
    bool? option2,
    bool? option3,
  }) async {
    _state = ItemState.loading;
    notifyListeners();

    try {
      _items = await getItemsUseCase(
        query: query,
        option1: option1,
        option2: option2,
        option3: option3,
      );

      _state = ItemState.loaded;
    } on Failure catch (e) {
      _errorMessage = e.message;
      _state = ItemState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _state = ItemState.error;
    }

    notifyListeners();
  }

  Future<bool> createItem(String title, String body) async {
    try {
      final newItem = ItemEntity(id: 0, title: title, body: body, userId: 1);
      final createdItem = await createItemUseCase(newItem);
      _items.insert(0, createdItem);
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateItem(ItemEntity item) async {
    try {
      final updatedItem = await updateItemUseCase(item);
      final index = _items.indexWhere((i) => i.id == item.id);
      if (index != -1) {
        _items[index] = updatedItem;
        notifyListeners();
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteItem(int id) async {
    try {
      await deleteItemUseCase(id);
      _items.removeWhere((i) => i.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }
}
