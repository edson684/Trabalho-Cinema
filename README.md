# 🎬 CineApp

Aplicação Flutter para descoberta de filmes, consumindo a **TMDB API** e com autenticação via **Firebase Auth**.

---

## 📱 Prints da Aplicação

> _Adicione aqui os prints das telas após rodar o app (Login, Home, Detalhe, Busca, Favoritos)._

---

## 🏗️ Arquitetura da Aplicação

```
┌─────────────────────────────────────────────────────────┐
│                        UI Layer                          │
│  LoginScreen │ HomeScreen │ DetailScreen │ SearchScreen  │
│                    FavoritesScreen                        │
└────────────────────────┬────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────┐
│               State Management (Provider)                │
│    AuthProvider │ MovieProvider │ FavoritesProvider      │
└────────────────────────┬────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────┐
│                   Repository Layer                       │
│  AuthRepository │ MovieRepository │ FavoritesRepository  │
└──────────┬──────────────────────────────┬───────────────┘
           │                              │
┌──────────▼──────────┐      ┌────────────▼──────────────┐
│   Firebase Auth      │      │        TMDB API            │
│  (Autenticação)      │      │  Filmes, Busca, Detalhes   │
└─────────────────────┘      └───────────────────────────┘
```

**Padrão:** Repository + Provider (separação clara de responsabilidades)

---

## 🚀 Tecnologias Utilizadas

| Tecnologia | Versão | Uso |
|---|---|---|
| Flutter | ≥ 3.0 | Framework principal |
| Dart | ≥ 3.0 | Linguagem |
| Firebase Core | ^2.24.2 | Inicialização Firebase |
| Firebase Auth | ^4.16.0 | Autenticação de usuários |
| Provider | ^6.1.1 | Gerenciamento de estado |
| Dio | ^5.4.0 | Requisições HTTP |
| Cached Network Image | ^3.3.1 | Cache de imagens |
| Shared Preferences | ^2.2.2 | Armazenamento local (favoritos) |
| Flutter Rating Bar | ^4.0.1 | Componente de avaliação |
| Shimmer | ^3.0.0 | Efeito de carregamento |
| Google Fonts | ^6.1.0 | Tipografia (Poppins) |

---

## ⚙️ Como Rodar o Projeto

### Pré-requisitos

- [Flutter SDK](https://flutter.dev/docs/get-started/install) ≥ 3.0
- [Firebase CLI](https://firebase.google.com/docs/cli) instalado
- Conta no [TMDB](https://www.themoviedb.org/) para obter a API Key
- Projeto criado no [Firebase Console](https://console.firebase.google.com/)

---

### 1. Clone o repositório

```bash
git clone https://github.com/SEU_USUARIO/cineapp.git
cd cineapp
```

### 2. Configure a TMDB API Key

Abra o arquivo `lib/core/constants/app_constants.dart` e substitua:

```dart
static const String tmdbApiKey = 'SUA_TMDB_API_KEY_AQUI';
```

> Obtenha sua chave em: https://www.themoviedb.org/settings/api

---

### 3. Configure o Firebase

```bash
# Instale o FlutterFire CLI (apenas uma vez)
dart pub global activate flutterfire_cli

# Configure o Firebase no projeto
flutterfire configure
```

Isso irá gerar o arquivo `lib/firebase_options.dart` automaticamente.

Depois, descomente as linhas no `lib/main.dart`:

```dart
import 'firebase_options.dart';

// e no initializeApp:
options: DefaultFirebaseOptions.currentPlatform,
```

No Firebase Console, ative o método de autenticação **E-mail/Senha** em:
`Authentication > Sign-in method > Email/Password`

---

### 4. Instale as dependências

```bash
flutter pub get
```

### 5. Rode o app

```bash
# Android
flutter run

# Web
flutter run -d chrome

# iOS (apenas macOS)
flutter run -d ios
```

### 6. Gere o APK (release)

```bash
flutter build apk --release
```

O APK estará em: `build/app/outputs/flutter-apk/app-release.apk`

### 7. Gere a versão Web

```bash
flutter build web --release
```

Os arquivos estarão em: `build/web/`

---

## 📁 Estrutura de Pastas

```
lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart      # URLs, API Key, configs
│   └── theme/
│       └── app_theme.dart          # Tema escuro do app
├── data/
│   ├── models/
│   │   ├── movie_model.dart        # Modelo de filme (lista)
│   │   └── movie_detail_model.dart # Modelo de detalhe + elenco
│   ├── repositories/
│   │   ├── auth_repository.dart    # Firebase Auth
│   │   ├── movie_repository.dart   # TMDB filmes
│   │   └── favorites_repository.dart # SharedPreferences
│   └── services/
│       └── tmdb_service.dart       # Chamadas à TMDB API
└── presentation/
    ├── providers/
    │   ├── auth_provider.dart      # Estado de autenticação
    │   ├── movie_provider.dart     # Estado de filmes
    │   └── favorites_provider.dart # Estado de favoritos
    ├── screens/
    │   ├── auth/
    │   │   ├── login_screen.dart
    │   │   └── register_screen.dart
    │   ├── home/
    │   │   └── home_screen.dart
    │   ├── detail/
    │   │   └── detail_screen.dart
    │   ├── search/
    │   │   └── search_screen.dart
    │   ├── favorites/
    │   │   └── favorites_screen.dart
    │   └── main_shell.dart         # Bottom navigation shell
    └── widgets/
        ├── movie_card.dart
        ├── featured_banner.dart
        └── section_header.dart
```

---

## 🔗 Links

- 📦 **APK para download:** _[adicione o link após build]_
- 🌐 **Versão Web:** _[adicione o link após deploy]_
- 📖 **TMDB API Docs:** https://developer.themoviedb.org/docs
- 🔥 **Firebase Console:** https://console.firebase.google.com/

---

## 👤 Autor

Desenvolvido como projeto acadêmico individual — Flutter + TMDB API + Firebase Auth.
