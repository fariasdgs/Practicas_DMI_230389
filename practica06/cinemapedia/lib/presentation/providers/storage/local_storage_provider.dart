import 'package:cinemapedia/domain/entities/content_type.dart';
import 'package:cinemapedia/domain/datasources/local_storage_datasource.dart';
import 'package:cinemapedia/infraestructure/datasources/drift_datasource.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localStorageProvider = Provider<LocalStorageDatasource>(
  (ref) => DriftDatasource(),
);

final seriesStorageProvider = Provider<LocalStorageDatasource>(
  (ref) => DriftDatasource(null, ContentType.series),
);

Provider<LocalStorageDatasource> storageFor(ContentType type) =>
    type == ContentType.series ? seriesStorageProvider : localStorageProvider;
