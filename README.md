# auth_storage_firebase

Aplicación Flutter con **Firebase Auth**, **Firebase Storage** e **image_picker**, organizada en dos capas: **data** y **ui** (MVVM + Provider).

## Estructura (`lib/`)

```
lib/
├── main.dart
├── data/          # modelos, datasources, repositorios, DI, Firebase
└── ui/            # pantallas, viewmodels, tema, app
```

## Configuración de Firebase

1. Crea un proyecto en [Firebase Console](https://console.firebase.google.com/).
2. Habilita **Authentication → Email/Password**.
3. Habilita **Storage** (plan Blaze si lo solicita Firebase).
4. Ejecuta `flutterfire configure` y reemplaza `lib/data/firebase_options.dart`.

## Ejecución

```bash
flutter pub get
flutter run
```

## Funcionalidades

- **Auth**: login/registro, validación, loading, SnackBars de error.
- **Profile**: email, avatar, galería/cámara, subida a `profiles/{uid}.jpg`, progreso, cerrar sesión.
