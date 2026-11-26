import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_nasreddin_hoca/oyun_nasreddin_hoca.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(nasreddinHocaConfig.title.length, 33);
    expect(nasreddinHocaConfig.tagline.length, 33);
    for (final s in nasreddinHocaConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(nasreddinHocaConfig.gameId, nasreddinHocaId);
    expect(nasreddinHocaRules.gameId, nasreddinHocaId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(nasreddinHocaRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: nasreddinHocaId, optionalMechanics: nasreddinHocaRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(nasreddinHocaRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
