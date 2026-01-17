
# 🎬 Movie Vault - Flutter Engineering Assignment

A high-performance Movie Application built with Flutter that interfaces with the TMDB API. This project demonstrates clean architecture, state management, and infinite scrolling.

## 🚀 Features
- **Splash Screen:** Branded entrance with automated routing.
- **Movies Landing:** 
    - Infinite scrolling (Pagination) using TMDB API.
    - Remote Search (API-based) with 500ms debouncing.
    - Horizontal Category chips.
- **State Management:** Unique per-user Favourites and Watchlist using the Provider pattern.
- **High-Fidelity Details:** 
    - Circular Progress Bar for user ratings.
    - Movie Banners & Overviews.
    - "Play Now" In-app notifications (Snackbars).

## 🛠️ Tech Stack & Dependencies
- **Language:** Dart 3.x
- **Framework:** Flutter
- **State Management:** `provider` (ChangeNotifier)
- **Networking:** `http`
- **Images:** `cached_network_image` (Optimized memory and disk caching)

## 💻 Local Setup Instructions

### 1. Prerequisites
- Flutter SDK installed (`flutter doctor` should be green).
- A TMDB API Key (Get it at [themoviedb.org](https://www.themoviedb.org/)).

### 2. Clone and Install
```bash
git clone <your-repo-url>
cd movie_vault
flutter pub get