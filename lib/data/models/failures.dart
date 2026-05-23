/// Representa un fallo de dominio o de infraestructura.
sealed class Failure {
  const Failure(this.message);

  final String message;
}

final class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

final class StorageFailure extends Failure {
  const StorageFailure(super.message);
}

final class ImagePickerFailure extends Failure {
  const ImagePickerFailure(super.message);
}
