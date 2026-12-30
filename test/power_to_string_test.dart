import 'package:math_expressions/math_expressions.dart';
import 'package:test/test.dart';

void main() {
  test('the sign of a negative base survives toString and parse', () {
    final context = ContextModel()..bindVariableName('x', Number(2));
    for (final expression in [
      Power(Number(-1), Number(2)),
      Power(Number(-3), Variable('x')),
      Power(Number(-0.0), Number(-1)),
    ]) {
      for (final parser in [GrammarParser(), ShuntingYardParser()]) {
        final parsed = parser.parse(expression.toString());

        expect(
          RealEvaluator(context).evaluate(parsed),
          RealEvaluator(context).evaluate(expression),
          reason: '$expression read as $parsed',
        );
      }
    }
  });
}
