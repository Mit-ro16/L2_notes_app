import 'package:assignment/domain/entities/notes.dart';
import 'package:assignment/domain/repository/notes_repository.dart';

class GetNotesUsecase {
  final NotesRepository repository;
  GetNotesUsecase(this.repository);

  Future<List<Notes>> call() async {
    return await repository.getNotes();
  }
}
