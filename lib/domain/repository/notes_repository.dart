import 'package:assignment/domain/entities/notes.dart';

abstract class NotesRepository {
  Future<List<Notes>> getNotes();
}
