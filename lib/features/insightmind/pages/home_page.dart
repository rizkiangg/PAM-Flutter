import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../presentation/providers/score_provider.dart';
import 'result_page.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final answers = ref.watch(answersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('InsightMind - Home'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Simulasi Jawaban Kuisioner (nilai 0-3)\nKlik tombol + untuk menambah jawaban acak.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                for (int i = 0; i < answers.length; i++) Chip(label: Text('${answers[i]}')),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: answers.isEmpty
                    ? null
                    : () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const ResultPage()),
                        );
                      },
                child: const Text('Lihat Hasil'),
              ),
            ),
          ],
        ),
      ),
      // Tambah jawaban acak via FAB
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        onPressed: () {
          final current = [...ref.read(answersProvider)];
          // batasi jumlah jawaban maksimal sesuai jumlah pertanyaan
          const maxQuestions = 9; // sesuai desain (q1..q9)
          if (current.length >= maxQuestions) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Maksimal $maxQuestions jawaban sudah tercapai')),
            );
            return;
          }

          // contoh: random nilai 0..3
          final newValue = (DateTime.now().millisecondsSinceEpoch % 4).toInt();
          current.add(newValue);
          ref.read(answersProvider.notifier).state = current;
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
