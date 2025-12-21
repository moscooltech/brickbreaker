import 'package:brick_breaker/game/components/brick.dart';

class LevelData {
  final int id;
  final int rows;
  final int columns;
  final List<int> grid; // 0 = empty, 1 = normal, 2 = strong, etc.

  const LevelData({
    required this.id,
    required this.rows,
    required this.columns,
    required this.grid,
  });

  static const LevelData level1 = LevelData(
    id: 1,
    rows: 4,
    columns: 7,
    grid: [
      1, 1, 1, 1, 1, 1, 1,
      1, 2, 1, 2, 1, 2, 1,
      1, 1, 1, 1, 1, 1, 1,
      0, 0, 0, 0, 0, 0, 0,
    ],
  );

  static const LevelData level2 = LevelData(
    id: 2,
    rows: 5,
    columns: 7,
    grid: [
      2, 2, 2, 2, 2, 2, 2,
      1, 1, 1, 1, 1, 1, 1,
      3, 0, 3, 0, 3, 0, 3,
      1, 1, 1, 1, 1, 1, 1,
      0, 0, 0, 0, 0, 0, 0,
    ],
  );

  static const LevelData level3 = LevelData(
    id: 3,
    rows: 6,
    columns: 7,
    grid: [
      3, 3, 3, 3, 3, 3, 3,
      2, 2, 2, 2, 2, 2, 2,
      1, 1, 1, 1, 1, 1, 1,
      1, 0, 1, 0, 1, 0, 1,
      2, 0, 2, 0, 2, 0, 2,
      0, 0, 0, 0, 0, 0, 0,
    ],
  );

  static const LevelData level4 = LevelData(
    id: 4,
    rows: 6,
    columns: 7,
    grid: [
      2, 0, 2, 0, 2, 0, 2,
      0, 2, 0, 2, 0, 2, 0,
      2, 0, 2, 0, 2, 0, 2,
      0, 2, 0, 2, 0, 2, 0,
      3, 3, 3, 3, 3, 3, 3,
      1, 1, 1, 1, 1, 1, 1,
    ],
  );

  static const LevelData level5 = LevelData(
    id: 5,
    rows: 7,
    columns: 7,
    grid: [
      3, 2, 3, 2, 3, 2, 3,
      2, 1, 2, 1, 2, 1, 2,
      3, 2, 3, 2, 3, 2, 3,
      2, 1, 2, 1, 2, 1, 2,
      1, 0, 1, 0, 1, 0, 1,
      0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0,
    ],
  );

  static const List<LevelData> levels = [level1, level2, level3, level4, level5];
}
