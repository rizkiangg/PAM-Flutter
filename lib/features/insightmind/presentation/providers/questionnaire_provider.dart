import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/question.dart';
import '../../domain/usecases/get_questions_usecase.dart';
import '../../data/repositories/question_repository_impl.dart';

/// State: map id pertanyaan -> skor (0..3)
class QuestionnaireState {
  final Map<String, int> answers;
  const QuestionnaireState({this.answers = const {}});

  QuestionnaireState copyWith({Map<String, int>? answers}) {
    return QuestionnaireState(answers: answers ?? this.answers);
  }

  bool get isComplete => answers.length >= defaultQuestions.length;

  int get totalScore => answers.values.fold(0, (a, b) => a + b);
}

class QuestionnaireNotifier extends StateNotifier<QuestionnaireState> {
  QuestionnaireNotifier() : super(const QuestionnaireState());

  void selectAnswer({required String questionId, required int score}) {
    final newMap = Map<String, int>.from(state.answers);
    newMap[questionId] = score;
    state = state.copyWith(answers: newMap);
  }

  void reset() {
    state = const QuestionnaireState();
  }
}

/// Provider daftar pertanyaan (konstan)

/// Repository provider (impl)
final questionRepositoryProvider = Provider<QuestionRepositoryImpl>((ref) {
  return QuestionRepositoryImpl();
});

/// Usecase provider
final getQuestionsUsecaseProvider = Provider<GetQuestionsUsecase>((ref) {
  final repo = ref.watch(questionRepositoryProvider);
  return GetQuestionsUsecase(repo);
});

/// Provider async daftar pertanyaan via usecase
final questionsProvider = FutureProvider<List<Question>>((ref) async {
  final usecase = ref.watch(getQuestionsUsecaseProvider);
  return usecase.call();
});

/// Provider state form
final questionnaireProvider = StateNotifierProvider<QuestionnaireNotifier, QuestionnaireState>((ref) {
  return QuestionnaireNotifier();
});
