# task_manager_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Track

Track A – Full Stack (Flutter + FastAPI)

---

## Features

* Create, Read, Update, Delete (CRUD) tasks
* Task dependency using **Blocked By**
* Debounced search (300ms delay)
* 2-second simulated API delay (non-blocking UI)
* Clean and responsive UI
* Autocomplete search suggestions
* Status filtering (To-Do, In Progress, Done)

---

## Tech Stack

* Frontend: Flutter (Dart)
* Backend: FastAPI (Python)
* Communication: REST API

---

## How to Run

### Backend

```bash
cd backend
uvicorn main:app --reload
```

### Frontend

```bash
cd task_manager_app
flutter run -d windows
```

---

## AI Usage

Used AI tools (ChatGPT) for:

* Debugging errors
* Improving UI/UX
* API integration
* Autocomplete implementation

### Issues Faced

* Import errors and file structure issues
* State management bugs
* API integration mismatches

### Fixes

* Restructured project folders
* Corrected imports
* Cleaned model and service layers

---

## Note on Database

Currently using **in-memory storage** for rapid development and simplicity.

Database integration (SQLite/PostgreSQL) can be easily added for persistence.

---

## Demo

Includes:

* Full CRUD operations
* Debounced search
* Backend integration
* Task dependency logic

---

