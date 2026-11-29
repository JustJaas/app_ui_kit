/// Estado del contenido de una página que depende de datos.
enum AppContentStatus {
  /// Los datos se están cargando.
  loading,

  /// Hay datos que mostrar.
  content,

  /// No hay datos (por ejemplo, una lista sin elementos).
  empty,

  /// Ocurrió un error al obtener los datos.
  error,
}
