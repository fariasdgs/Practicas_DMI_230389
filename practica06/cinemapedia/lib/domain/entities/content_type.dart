enum ContentType {
  movie('movie', 'movies'),
  series('tv', 'series');

  const ContentType(this.tmdbPath, this.labelKey);

  final String tmdbPath;
  final String labelKey;

  String catalogId(String id) => this == series ? 'tv/$id' : id;

  static ContentType typeOf(String catalogId) =>
      catalogId.startsWith('tv/') ? series : movie;

  static String tmdbDetailPath(String catalogId) =>
      typeOf(catalogId) == series ? '/$catalogId' : '/movie/$catalogId';
}
