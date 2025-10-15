// Abstraksi repository untuk entitas Question

import '../entities/question.dart';

abstract class QuestionRepository {
  Future<List<Question>> fetchQuestions();
}
