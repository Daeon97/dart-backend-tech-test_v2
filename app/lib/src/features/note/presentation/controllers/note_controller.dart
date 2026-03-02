import 'dart:async';
import 'dart:convert';

import 'package:shelf/shelf.dart';

import '../../data/services/note_service.dart';

/// Intermediate API that performs note related
/// operations on behalf of the client
final class NoteController {
  /// Intermediate API that performs note related
  /// operations on behalf of the client
  const NoteController(
    NoteService noteService,
  ) : _noteService = noteService;

  final NoteService _noteService;

  /// Creates a new note
  Future<Response> createNote(Request request) async {
    final requestBody = await _parseRequestBody(request);

    var title = requestBody['title'];
    var content = requestBody['content'];

    final titleValidationResult = _noteTitleValidationResult(title);
    if (titleValidationResult != null) return titleValidationResult;

    final contentValidationResult = _noteContentValidationResult(content);
    if (contentValidationResult != null) return contentValidationResult;

    title = (title as String).trim();
    content = (content as String).trim();

    // [createNote] could throw. Consider using a try-catch block
    final note = await _noteService.createNote(
      title: title,
      content: content,
    );

    return _created(note.toJson());
  }

  /// Lists all available notes in a paginated manner
  Future<Response> listNotes(Request request) async {
    final queryParameters = request.requestedUri.queryParameters;

    final page = queryParameters['page'] ?? '1';
    final limit = queryParameters['limit'] ?? '20';

    final pageQueryParameterValidationResult =
        _pageQueryParameterValidationResult(page);

    if (pageQueryParameterValidationResult != null) {
      return pageQueryParameterValidationResult;
    }

    final limitQueryParameterValidationResult =
        _limitQueryParameterValidationResult(limit);

    if (limitQueryParameterValidationResult != null) {
      return limitQueryParameterValidationResult;
    }

    // [listNotes] could throw. Consider using a try-catch block
    final listNotes = await _noteService.listNotes(
      page: int.parse(page),
      limit: int.parse(limit),
    );

    return _ok(
      listNotes.toJson(
        (noteDTO) => noteDTO.toJson(),
      ),
    );
  }

  /// Gets a single note by its ID
  Future<Response> getNote(Request request, String id) async {
    // [getNote] could throw. Consider using a try-catch block
    final note = await _noteService.getNote(id);

    if (note == null) return _notFound('Note not found');

    return _ok(note.toJson());
  }

  /// Updates a note by its ID
  Future<Response> updateNote(Request request, String id) async {
    final requestBody = await _parseRequestBody(request);

    var title = requestBody['title'];
    var content = requestBody['content'];

    final titleValidationResult = _noteTitleValidationResult(title);
    if (titleValidationResult != null) return titleValidationResult;

    final contentValidationResult = _noteContentValidationResult(content);
    if (contentValidationResult != null) return contentValidationResult;

    title = (title as String).trim();
    content = (content as String).trim();

    // [updateNote] could throw. Consider using a try-catch block
    final note = await _noteService.updateNote(
      id: id,
      title: title,
      content: content,
    );

    if (note == null) return _notFound('Note not found');

    return _ok(note.toJson());
  }

  /// Deletes a note by its ID
  Future<Response> deleteNote(Request request, String id) async {
    // [deleteNote] could throw. Consider using a try-catch block
    final note = await _noteService.deleteNote(id);

    if (note == null) return _notFound('Note not found');

    return _deleted();
  }

  /// Parses the request body into a [Map]
  Future<Map<dynamic, dynamic>> _parseRequestBody(Request request) async =>
      jsonDecode(await request.readAsString()) as Map<dynamic, dynamic>;

  /// Check to make sure the note title sent from the
  /// client satisfies certain required conditions
  Response? _noteTitleValidationResult(dynamic title) {
    if (title == null) return _badRequest('Kindly specify a title');

    if (title is! String) return _badRequest('Title should be a String');

    if (title.trim().isEmpty) return _badRequest('Title cannot be empty');

    if (title.trim().length > 120) {
      return _badRequest('Title should not exceed 120 characters');
    }

    return null;
  }

  /// Check to make sure the note content sent from the
  /// client satisfies certain required conditions
  Response? _noteContentValidationResult(dynamic content) {
    if (content == null) return _badRequest('Kindly specify some content');

    if (content is! String) return _badRequest('Content should be a String');

    if (content.trim().length > 10000) {
      return _badRequest('Content should not exceed 10000 characters');
    }

    return null;
  }

  Response _created([Map<String, dynamic>? json]) => Response(
    201,
    body: switch (json) {
      != null => jsonEncode(json),
      _ => null,
    },
    headers: _contentTypeApplicationJSONHeader,
  );

  Response _notFound(String message) => Response.notFound(
    jsonEncode({'message': message}),
    headers: _contentTypeApplicationJSONHeader,
  );

  Response _ok([Map<String, dynamic>? json]) => Response.ok(
    switch (json) {
      != null => jsonEncode(json),
      _ => null,
    },
    headers: _contentTypeApplicationJSONHeader,
  );

  Response _deleted([Map<String, dynamic>? json]) => Response(
    switch (json) {
      != null => 200,
      _ => 204,
    },
    body: switch (json) {
      != null => jsonEncode(json),
      _ => null,
    },
    headers: switch (json) {
      != null => _contentTypeApplicationJSONHeader,
      _ => null,
    },
  );

  Map<String, String> get _contentTypeApplicationJSONHeader => {
    'content-type': 'application/json',
  };

  /// Check to make sure query parameters sent from the
  /// client satisfies certain required conditions
  Response? _pageQueryParameterValidationResult(String page) {
    final pageNumber = int.tryParse(page);

    if (page.trim().isEmpty || pageNumber == null) {
      return _badRequest('Kindly specify a valid page number');
    }

    if (pageNumber <= 0) {
      return _badRequest('Kindly specify a page number greater than 0');
    }

    return null;
  }

  Response? _limitQueryParameterValidationResult(String limit) {
    final limitNumber = int.tryParse(limit);

    if (limit.trim().isEmpty || limitNumber == null) {
      return _badRequest('Kindly specify a valid limit');
    }

    if (limitNumber <= 0) {
      return _badRequest('Kindly specify a limit greater than 0');
    }

    if (limitNumber > 20) {
      return _badRequest('Kindly specify a limit less than or equal to 20');
    }

    return null;
  }

  Response _badRequest(String message) => Response.badRequest(
    body: jsonEncode({'message': message}),
    headers: _contentTypeApplicationJSONHeader,
  );
}
