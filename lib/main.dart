import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'core/network/dio_client.dart';
import 'core/storage/storage_service.dart';

// Features
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/usecases/auth_usecases.dart';
import 'features/auth/presentation/providers/auth_provider.dart';

import 'features/items/data/datasources/item_remote_data_source.dart';
import 'features/items/data/repositories/item_repository_impl.dart';
import 'features/items/domain/usecases/item_usecases.dart';
import 'features/items/presentation/providers/item_provider.dart';

import 'features/notes/data/models/note_model.dart';
import 'features/notes/data/datasources/note_local_data_source.dart';
import 'features/notes/data/repositories/note_repository_impl.dart';
import 'features/notes/domain/usecases/note_usecases.dart';
import 'features/notes/presentation/providers/note_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(NoteModelAdapter());
  
  final notesBox = await Hive.openBox<NoteModel>('notesBox');

  final storageService = StorageService();

  // Auth
  final authDioClient = AuthDioClient();
  final authRemoteDS = AuthRemoteDataSourceImpl(authDioClient.dio);
  final authRepo = AuthRepositoryImpl(authRemoteDS, storageService);
  
  // Items
  final itemsClient = DioClient(storageService);

  final itemRemoteDS = ItemRemoteDataSourceImpl(dio: itemsClient.dio);
  final itemRepo = ItemRepositoryImpl(remoteDataSource: itemRemoteDS);

  // Notes
  final noteLocalDS = NoteLocalDataSourceImpl(notesBox);
  final noteRepo = NoteRepositoryImpl(localDataSource: noteLocalDS);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            loginUseCase: LoginUseCase(authRepo),
            logoutUseCase: LogoutUseCase(authRepo),
            checkAuthUseCase: CheckAuthUseCase(authRepo),
          )..checkAuthStatus(),
        ),
        ChangeNotifierProvider(
          create: (_) => ItemProvider(
            getItemsUseCase: GetItemsUseCase(itemRepo),
            createItemUseCase: CreateItemUseCase(itemRepo),
            updateItemUseCase: UpdateItemUseCase(itemRepo),
            deleteItemUseCase: DeleteItemUseCase(itemRepo),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => NoteProvider(
            getNotesUseCase: GetNotesUseCase(noteRepo),
            createNoteUseCase: CreateNoteUseCase(noteRepo),
            updateNoteUseCase: UpdateNoteUseCase(noteRepo),
            deleteNoteUseCase: DeleteNoteUseCase(noteRepo),
          ),
        ),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}
