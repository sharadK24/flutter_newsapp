# 📰 Flutter News App (MVVM Architecture)

A Flutter application that fetches and displays the latest news using **NewsAPI**, built with **MVVM (Model–View–ViewModel)** architecture for clean code and scalability.

---

## 🚀 Features

* Fetch latest news from NewsAPI
* Category-wise news browsing
* Detailed article view
* Clean and scalable MVVM architecture
* Responsive UI for Android

---

## 🏗️ Architecture (MVVM)

This project follows **MVVM architecture** to separate concerns and improve maintainability.

### Layers Explanation:

* **Model**
  Handles data structures (e.g. `ArticleModel`)

* **View**
  UI screens like Home, Category, and Article Detail screens

* **ViewModel**
  Business logic and state management

* **Repository**
  Manages data sources and API calls

* **Service**
  Handles HTTP requests and API responses

---

## 🔧 Installation & Setup

### 1️⃣ Clone the repository

```bash
git clone https://github.com/sharadK24/flutter_newsapp.git
cd flutter_newsapp
```

### 2️⃣ Install dependencies

```bash
flutter pub get
```

### 3️⃣ Add NewsAPI Key

* Create an account at 👉 [https://newsapi.org](https://newsapi.org)
* Open `lib/core/constants/api_constants.dart`
* Add your API key:

```dart
class ApiConstants {
  static const String baseUrl = "https://newsapi.org/v2";
  static const String apiKey = "YOUR_NEWS_API_KEY";
}
```

### 4️⃣ Run the app

```bash
flutter run
```

---

## 🛠️ Technologies Used

* Flutter
* Dart
* REST API (NewsAPI)
* HTTP package
* Provider (State Management)
