import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../providers/item_provider.dart';
import '../../../../ui_config.dart';
import '../../../../core/theme/app_outline_button_style.dart';
import '../../../../core/widgets/item_card.dart';
import '../../../../core/widgets/item_model.dart';
import '../../../../core/widgets/item_card_skeleton.dart';
import '../../../../core/theme/app_button_style.dart';

class ItemsListScreen extends StatefulWidget {
  const ItemsListScreen({super.key});

  @override
  State<ItemsListScreen> createState() => _ItemsListScreenState();
}

class _ItemsListScreenState extends State<ItemsListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ItemProvider>().loadItems();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Items (Remote)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => context.push('/profile'),
          ),
        ],
      ),
      body: Consumer<ItemProvider>(
        builder: (context, provider, child) {
          if (provider.state == ItemState.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(provider.errorMessage ?? 'Error al cargar los datos'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.loadItems(),
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              /// 🔥 HEADER
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Items (Remoto)',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        OutlinedButton(
                          style: AppOutlinedButtonStyles.outline(
                              UiConfig.btnSuccess),
                          onPressed: () => _showSearchModal(context),
                          child: const Icon(Icons.search),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton(
                          style: AppOutlinedButtonStyles.outline(
                              UiConfig.btnPrimary),
                          onPressed: () => context.push('/items/create'),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.add),
                              SizedBox(width: 8),
                              Text('Crear nuevo'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Expanded(
                child: provider.state == ItemState.loading
                    ? ListView.builder(
                        padding: const EdgeInsets.fromLTRB(0, 4, 0, 16),
                        itemCount: 6,
                        itemBuilder: (_, __) => const SkeletonCard(),
                      )
                    : provider.items.isEmpty
                        ? const Center(
                            child: Text('Sin items encontrados.'),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.fromLTRB(0, 4, 0, 16),
                            itemCount: provider.items.length,
                            itemBuilder: (context, index) {
                              final item = provider.items[index];

                              final mappedItem = ItemModel(
                                header: item.id.toString(),
                                status_type: '1',
                                status_text: 'Pendiente',
                                title: item.title,
                                subtittle: 'Sin Asignar',
                                details: item.body,
                                footer_left: 'ETA: 24 Oct 2023',
                                footer_right: 'details',
                                icon_type: '',
                                icon_img: '',
                              );

                              return ItemCard(
                                item: mappedItem,
                                onTap: () =>
                                    context.push('/items/edit', extra: item),
                              );
                            },
                          ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Borrar Item'),
        content: const Text('Esta a punto de borrar el dato, desea continuar?'),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<ItemProvider>().deleteItem(id).then((success) {
                if (success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Item borrado correctamente')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Error en el borrado del Item')),
                  );
                }
              });
            },
            style: AppButtonStyles.solid(UiConfig.btnError),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.delete),
                SizedBox(width: 8),
                Text('Borrar'),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: AppButtonStyles.solid(UiConfig.btnSecondary),
            onPressed: () => Navigator.pop(ctx),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.cancel),
                SizedBox(width: 8),
                Text('Cancelar'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showSearchModal(BuildContext context) {
    final TextEditingController searchController = TextEditingController();

    bool check1 = false;
    bool check2 = false;
    bool check3 = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // 🔥 importante para teclado
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// 🔹 HANDLE (detalle visual pro)
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  /// 🔹 TÍTULO
                  const Text(
                    'Buscar Items',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// INPUT
                  TextField(
                    controller: searchController,
                    decoration: const InputDecoration(
                      labelText: 'Buscar...',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),

                  const SizedBox(height: 16),

                  ///CHECKBOXES
                  CheckboxListTile(
                    value: check1,
                    onChanged: (value) =>
                        setState(() => check1 = value ?? false),
                    title: const Text('Opción 1'),
                    contentPadding: EdgeInsets.zero,
                  ),
                  CheckboxListTile(
                    value: check2,
                    onChanged: (value) =>
                        setState(() => check2 = value ?? false),
                    title: const Text('Opción 2'),
                    contentPadding: EdgeInsets.zero,
                  ),
                  CheckboxListTile(
                    value: check3,
                    onChanged: (value) =>
                        setState(() => check3 = value ?? false),
                    title: const Text('Opción 3'),
                    contentPadding: EdgeInsets.zero,
                  ),

                  const SizedBox(height: 16),

                  ///BOTONES
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: AppButtonStyles.solid(UiConfig.btnPrimary),
                          onPressed: () {
                            Navigator.pop(ctx);

                            context.read<ItemProvider>().loadItems(
                                  query: searchController.text,
                                  option1: check1,
                                  option2: check2,
                                  option3: check3,
                                );
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.search),
                              SizedBox(width: 8),
                              Text('Buscar'),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(ctx),
                          style: AppButtonStyles.solid(UiConfig.btnError),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.cancel),
                              SizedBox(width: 8),
                              Text('Cancelar'),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
