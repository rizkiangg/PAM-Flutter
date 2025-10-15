// Usecase: ambil daftar pertanyaan

import '../entities/question.dart';
import '../repositories/question_repository.dart';

class GetQuestionsUsecase {
  final QuestionRepository repository;

  GetQuestionsUsecase(this.repository);

  Future<List<Question>> call() => repository.fetchQuestions();
}
