import 'package:flutter/material.dart';
import '../../ui_config.dart';

class SearchableDropdown<T> extends StatefulWidget {
  final List<T> items;
  final String Function(T) itemAsString;
  final T? selectedItem;
  final Function(T) onChanged;
  final String hintText;
  final String searchHintText;

  const SearchableDropdown({
    super.key,
    required this.items,
    required this.itemAsString,
    required this.onChanged,
    this.selectedItem,
    this.hintText = 'Seleccionar',
    this.searchHintText = 'Buscar...',
  });

  @override
  State<SearchableDropdown<T>> createState() => _SearchableDropdownState<T>();
}

class _SearchableDropdownState<T> extends State<SearchableDropdown<T>> {
  void _openModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        List<T> filteredItems = List.from(widget.items);
        TextEditingController controller = TextEditingController();

        return StatefulBuilder(
          builder: (context, setModalState) {
            void filter(String query) {
              final results = widget.items.where((item) {
                return widget
                    .itemAsString(item)
                    .toLowerCase()
                    .contains(query.toLowerCase());
              }).toList();

              setModalState(() {
                filteredItems = results;
              });
            }

            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                height: 400,
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // 🔍 Buscador
                    TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: widget.searchHintText,
                        prefixIcon: const Icon(Icons.search),
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: filter,
                    ),

                    const SizedBox(height: 12),

                    // 📋 Lista
                    Expanded(
                      child: filteredItems.isEmpty
                          ? const Center(child: Text('Sin resultados'))
                          : ListView.builder(
                              itemCount: filteredItems.length,
                              itemBuilder: (_, index) {
                                final item = filteredItems[index];
                                return ListTile(
                                  title: Text(
                                    widget.itemAsString(item),
                                  ),
                                  onTap: () {
                                    widget.onChanged(item);
                                    Navigator.pop(context);
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayText = widget.selectedItem != null
        ? widget.itemAsString(widget.selectedItem as T)
        : widget.hintText;

    return GestureDetector(
      onTap: _openModal,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: UiConfig.inputDecorationBorder),
          borderRadius: BorderRadius.circular(12),
          color: UiConfig.inputDecorationFill,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(displayText),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }
}
