import 'package:shelf_router/shelf_router.dart';

import '../../features/note/data/services/note_service.dart';
import '../../features/note/presentation/controllers/note_controller.dart';
import '../database/app_database.dart';

/// Top level application routes
Router get appRouter => Router()..mount('/v1/notes', noteRouter.call);

/// Note routes
Router get noteRouter {
  final database = AppDatabase();
  final noteService = NoteService(database);
  final noteController = NoteController(noteService);

  return Router()
    ..post('/', noteController.createNote)
    ..get('/', noteController.listNotes)
    ..get('/<id>', noteController.getNote)
    ..put('/<id>', noteController.updateNote)
    ..delete('/<id>', noteController.deleteNote);
}
