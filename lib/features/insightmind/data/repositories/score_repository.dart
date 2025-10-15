// Simple repository to calculate total score from answers

class ScoreRepository {
  /// Menjumlahkan seluruh jawaban kuisioner (tiap jawaban berupa integer).
  int calculateScore(List<int> answers) {
    if (answers.isEmpty) return 0;
    return answers.reduce((a, b) => a + b);
  }
}
