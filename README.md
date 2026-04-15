

# CineFolk - Movie App

This is a Flutter app where users can view movies, see movie details, and bookmark their favorite movies. The app also supports offline data and background syncing.

---

## Features

* View list of movies
* See movie details
* Add users
* Bookmark movies
* Offline support using local database
* Background sync for users

---

## Tech Used

* Flutter
* Riverpod
* Drift (SQLite)
* Dio
* WorkManager

---

## Folder Structure (High Level)

```text
lib/
  core/
  database/
  features/
    movies/
    users/
```

---

## Bookmark Feature

* User can bookmark/unbookmark a movie
* Data is stored in local database
* UI updates automatically using streams

---

## Offline Support

* Data is stored in local DB
* App works without internet
* When internet is available, data syncs automatically

---

## How to Run

```bash
flutter pub get
flutter run
```

---

## Notes

* Uses TMDB API for movies
* Requires internet for first load
* After that works offline

---

## Author

Gourav
