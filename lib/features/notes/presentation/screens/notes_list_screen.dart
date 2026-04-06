import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../providers/note_provider.dart';
import '../../../../ui_config.dart';
import '../../../../core/theme/app_outline_button_style.dart';
import '../../../../core/theme/app_button_style.dart';

class NotesListScreen extends StatefulWidget {
  const NotesListScreen({super.key});

  @override
  State<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NoteProvider>().loadNotes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notes (Local)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => context.push('/profile'),
          ),
        ],
      ),
      body: Consumer<NoteProvider>(
        builder: (context, provider, child) {
          if (provider.state == NoteState.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.state == NoteState.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(provider.errorMessage ?? 'Error al cargar los datos'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.loadNotes(),
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          if (provider.notes.isEmpty) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Notes (Local)',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      OutlinedButton(
                          style: AppOutlinedButtonStyles.outline(
                              UiConfig.btnPrimary),
                          onPressed: () => context.push('/notes/create'),
                          child: const Text('Crear Nueva Nota')),
                    ],
                  ),
                ),
                const Expanded(
                  child: Center(child: Text('Sin notas encontradas.')),
                ),
              ],
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 🔥 HEADER PERSONALIZADO (TÍTULO + BOTÓN)
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Notes (Local)',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    OutlinedButton(
                      style:
                          AppOutlinedButtonStyles.outline(UiConfig.btnPrimary),
                      onPressed: () => context.push('/notes/create'),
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
              ),
              Expanded(
                child: Card(
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListView.separated(
                    itemCount: provider.notes.length,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final note = provider.notes[index];
                      return ListTile(
                        title: Text(note.title,
                            maxLines: 1, overflow: TextOverflow.ellipsis),
                        subtitle: Text(
                          '${DateFormat.yMMMd().format(note.createdAt)} - ${note.content}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () => context.push('/notes/edit', extra: note),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _showDeleteDialog(context, note.id!),
                        ),
                      );
                    },
                  ),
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
        title: const Text('Borrar nota'),
        content: const Text('Esta a punto de borrar el dato, desea continuar?'),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<NoteProvider>().deleteNote(id).then((success) {
                if (success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Nota borrado correctamente')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Error en el borrado de la nota')),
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
}
