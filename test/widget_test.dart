import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_apphuss/Global/quiz_data.dart';

void main() {
  group('quiz data', () {
    test('has categories with names and questions', () {
      expect(dataModel, isNotEmpty);
      for (final category in dataModel) {
        expect(category['categoryName'], isNotEmpty);
        expect(category['data'], isNotEmpty);
      }
    });

    test('every question has answers and exactly one scoring answer', () {
      for (final category in dataModel) {
        for (final question in category['data']) {
          final answers = question['answers'] as List;
          expect(answers, isNotEmpty, reason: question['question']);

          final scoring = answers.where((a) => a['score'] == 1).length;
          expect(scoring, 1, reason: question['question']);
        }
      }
    });
  });
}
