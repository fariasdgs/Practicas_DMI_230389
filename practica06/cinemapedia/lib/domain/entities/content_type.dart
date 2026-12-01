enum ContentType {
  movie('movie'),
  series('tv');

  const ContentType(this.tmdbPath);

  final String tmdbPath;

  String catalogId(String id) => this == series ? 'tv/$id' : id;

  static ContentType typeOf(String catalogId) =>
      catalogId.startsWith('tv/') ? series : movie;

  static String tmdbDetailPath(String catalogId) =>
      typeOf(catalogId) == series ? '/$catalogId' : '/movie/$catalogId';
}
