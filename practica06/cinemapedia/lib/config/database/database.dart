import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'database.g.dart';

class FavoriteMovies extends Table {
  IntColumn get movieId => integer()();
  TextColumn get contentType => text().withDefault(const Constant('movie'))();
  TextColumn get backdropPath => text()();
  TextColumn get originalTitle => text()();
  TextColumn get posterPath => text()();
  TextColumn get title => text()();
  RealColumn get voteAverage => real().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {movieId, contentType};
}

@DriftDatabase(tables: [FavoriteMovies])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'cinemapedia',
              web: DriftWebOptions(
                sqlite3Wasm: Uri.parse('sqlite3.wasm'),
                driftWorker: Uri.parse('drift_worker.dart.js'),
              ),
            ),
      );

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.alterTable(
          TableMigration(
            favoriteMovies,
            newColumns: [favoriteMovies.contentType],
          ),
        );
      }
    },
  );
}

final db = AppDatabase();
