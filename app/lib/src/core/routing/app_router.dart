import 'package:shelf_router/shelf_router.dart';

import '../../features/feature_flag/data/services/feature_flag_service.dart';
import '../../features/feature_flag/presentation/controllers/feature_flag_controller.dart';
import '../../features/health/presentation/controllers/health_controller.dart';
import '../../features/note/data/services/note_service.dart';
import '../../features/note/presentation/controllers/note_controller.dart';
import '../database/app_database.dart';

/// Top level application routes
Router get appRouter => Router()
  ..mount('/health', healthRoutes.call)
  ..mount('/v1', v1Routes.call);

/// Health routes
Router get healthRoutes {
  const healthController = HealthController();

  return Router()..get('/', healthController.getHealth);
}

/// v1 routes
Router get v1Routes => Router()
  ..mount('/feature-flags', featureFlagRoutes.call)
  ..mount('/notes', noteRoutes.call);

/// Feature flag routes
Router get featureFlagRoutes {
  const featureFlagService = FeatureFlagService();
  const featureFlagController = FeatureFlagController(featureFlagService);

  return Router()..get('/', featureFlagController.getFeatureFlag);
}

/// Note routes
Router get noteRoutes {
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
