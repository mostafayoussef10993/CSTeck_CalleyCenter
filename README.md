## ⚡ Getting Started
### Prerequisites
- [Flutter SDK](https://flutter.dev/docs/get-started/install)  
- Dart >= 3.0  

### Installation

git clone [https://github.com/your-username/calley-center.git](https://github.com/mostafayoussef10993/CSTeck_CalleyCenter)

# Navigate to project directory
cd calley-center

# Install dependencies
flutter pub get

# Run the app
flutter run

# 📱 Calley Center

Calley Center is a mobile application built with **Flutter** that helps users manage and organize their work calls effectively.  
The app provides a clear structure for managing calls whether they are **Pending, Dialled, or Scheduled**, with full details and reminders.

---

## 🚀 Features
- ✅ Manage and track calls (Pending, Dialled, Scheduled)  
- 📞 View detailed information about each call  
- 🗓️ Schedule calls and get reminders  
- 🔗 Full integration with remote APIs  
- 🎨 UI/UX implemented according to a **Figma design system**  

---

## 🏛️ Architecture
This project follows **Clean Architecture principles** to ensure scalability, maintainability, and testability.  

### Layers:
1. **Presentation Layer**  
   - Built with **Flutter Widgets**  
   - State management handled by **Cubit (from Bloc library)**  

2. **Domain Layer**  
   - Business logic separated into **UseCases**  
   - Entities represent core business models  

3. **Data Layer**  
   - Responsible for API integration & repositories  
   - Uses models & mappers to convert data  

4. **Core Layer**  
   - Contains base classes, utilities, and **Service Locator** for dependency injection  

---

## 🛠️ Tech Stack
- **Flutter** (Dart)  
- **Clean Architecture**  
- **Cubit (Bloc)** for state management  
- **Service Locator** for dependency injection  
- **UseCases** for business logic separation  
- **REST API integration**  

---

## 🌐 API Integration
The app integrates with a REST API documented here:  
👉 [API Documentation](https://documenter.getpostman.com/view/38199901/2sB34Zpiy9#15e5ed1c-9d80-4dc4-9c59-15ba9019f23b)

---

## 🎨 Design
The UI/UX of the app was implemented based on a **Figma design file**:  
👉 [Figma File](YOUR_FIGMA_URL_HERE)

---

## 📂 Project Structure
lib/
│── config/ # App-level configurations (assets, themes, etc.)
│── core/ # Core utilities, error handling, service locator
│── data/ # Models, repositories, and API integration



│── domain/ # Entities and UseCases
│── presentation/ # UI screens, Cubits, and Widgets
│── main.dart # App entry point
