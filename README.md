# 🩺 Disease Categories App

A simple Flutter mobile application that displays categorized lists of diseases, inspired by Wikipedia-style medical taxonomy. The app is powered by a Django REST Framework backend that serves structured data via RESTful APIs.

---

## 📱 Features

- Browse disease categories (e.g., Infectious, Genetic, Mental Health)
- View detailed information for each disease
- Search diseases by name or category
- Clean, responsive UI for mobile devices

---

## 🚀 Tech Stack

### Frontend
- **Flutter**: Cross-platform mobile development
- **Dart**: Programming language
- **http / Dio**: API integration
- **Provider / Riverpod** *(optional)*: State management

### Backend
- **Django REST Framework**: Provides RESTful API endpoints
- **SQLite / PostgreSQL**: Database for disease data
- **Simple token-based auth** *(optional)*: For future user features

> ⚠️ Backend is abstracted and not exposed in this repository. API endpoints are assumed to be available and documented separately.

---

## 📦 Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/yourusername/disease-categories-app.git
cd disease-categories-app

flutter pub get

flutter run
