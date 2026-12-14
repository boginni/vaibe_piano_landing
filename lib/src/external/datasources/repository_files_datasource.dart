/// Reads this project's own files, by their path from its root.
abstract interface class RepositoryFilesDatasource {
  Future<String> readText(String path);
}
