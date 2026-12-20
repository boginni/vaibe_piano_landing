/// A reader of this project's files: [readText] takes paths from its root.
abstract interface class RepositoryFilesDatasource {
  Future<String> readText(String path);
}
