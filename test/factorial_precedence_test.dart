import 'package:math_expressions/math_expressions.dart';
import 'package:test/test.dart';

void main() {
  test('factorial binds tighter than a power', () {
    final parser = GrammarParser();
    final evaluator = RealEvaluator();
    for (final MapEntry(:key, :value) in {
      '2^3!': 64,
      '3!^2': 36,
      '2*3!^2': 72,
      '(2^3)!': 40320,
      '-3!': -6,
    }.entries) {
      expect(evaluator.evaluate(parser.parse(key)), value, reason: key);
    }
  });
}
