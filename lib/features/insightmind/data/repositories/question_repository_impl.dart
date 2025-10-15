// Implementasi placeholder untuk QuestionRepository (data layer)

import '../../domain/entities/question.dart';
import '../../domain/repositories/question_repository.dart';

class QuestionRepositoryImpl implements QuestionRepository {
  @override
  Future<List<Question>> fetchQuestions() async {
    // saat ini ambil dari defaultQuestions yang ada di domain/entities
    await Future.delayed(const Duration(milliseconds: 100));
    return defaultQuestions;
  }
}
