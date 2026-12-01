
<div align="center">

# 🏃 StepUp

### Your Steps. Your Campus. Your Community.

**A Smart Campus Fitness & Social Challenge Platform**

Built for students of **Thapar Institute of Engineering & Technology**

<br/>

![Platform](https://img.shields.io/badge/Platform-Android-brightgreen?style=for-the-badge&logo=android)
![Flutter](https://img.shields.io/badge/Flutter-App-02569B?style=for-the-badge&logo=flutter)
![Firebase](https://img.shields.io/badge/Backend-Firebase-FFCA28?style=for-the-badge&logo=firebase)
![Kotlin](https://img.shields.io/badge/Native-Kotlin-7F52FF?style=for-the-badge&logo=kotlin)

<br/>

**Project Lead: Bhavya Jindal**

</div>

---

## 🌟 About StepUp

StepUp is a campus-focused fitness and community application designed to encourage students to stay active, build friendships, and participate in friendly fitness competitions.

The platform combines genuine step tracking with social interaction, gamification, and campus-wide challenges to make fitness more engaging and competitive.

Unlike ordinary step counters, StepUp focuses on **activity integrity** by verifying steps before allowing them to contribute to rankings, rewards, and competitions.

### 🎯 Our Vision

To create a healthier, more connected campus where students motivate each other through everyday physical activity and friendly competition.

---

## ✨ Key Features

| Feature | Description |
|---|---|
| 👟 Verified Step Tracking | Tracks and verifies genuine physical activity. |
| 🤝 Buddy Discovery | Discover students, connect, and build fitness partnerships. |
| 🏆 Fitness Challenges | Participate in individual, buddy, hostel, and campus challenges. |
| 📊 Leaderboards | Compete through daily, weekly, monthly, and campus rankings. |
| 🎮 Gamification | Earn achievements, maintain streaks, and collect virtual points. |
| 🔔 Notifications | Stay updated with challenges, requests, and achievements. |
| 👤 User Profiles | Manage personal information, profile photos, and preferences. |
| 🛡️ Activity Integrity | Detect suspicious movement and prevent invalid step rewards. |

---

## 🧠 Technology Stack

### Mobile Application
- Flutter
- Dart
- Material 3
- Kotlin

### Backend & Database
- Firebase Authentication
- Cloud Firestore
- Firebase Cloud Functions
- Firebase Storage

### Motion & Step Verification
- Android Hardware Step Counter
- Accelerometer
- Gyroscope
- Kotlin Sensor Pipeline

### Web Dashboard
- React
- Vite
- TypeScript
- Express
- Prisma / PostgreSQL target schema

---

## 🏗️ System Architecture

The current integrated application follows a layered architecture.

| Layer | Technologies | Responsibility |
|---|---|---|
| Frontend | Flutter, Dart | User interface, navigation, and application state. |
| Native Engine | Kotlin, Android Sensors | Step collection and motion classification. |
| Backend | Firebase Cloud Functions, TypeScript | Business logic, validation, challenges, and rewards. |
| Database | Cloud Firestore | User profiles, activity records, and application data. |
| Storage | Firebase Storage | Profile images and uploaded content. |
| Security | Firestore & Storage Rules | Data access control and protection. |

### 🔐 Step Verification Pipeline

StepUp categorizes activity into five states:

1. **Raw** – Steps received from the device.
2. **Pending** – Steps awaiting verification.
3. **Verified** – Steps approved for rewards and rankings.
4. **Rejected** – Steps that fail verification.
5. **Suspicious** – Activity flagged for further evaluation.

Only verified steps contribute to leaderboards, rewards, and competitions.

---

## 📂 Repository Structure

The repository contains multiple branches representing different development stages.

| Branch | Description |
|---|---|
| [`main`](https://github.com/DishaGoyal16/StepUp/tree/main) | Main repository documentation and final academic deliverables. |
| [`Complete_Flutter_App`](https://github.com/DishaGoyal16/StepUp/tree/Complete_Flutter_App) | Main integrated Flutter application with Kotlin and Firebase backend. |
| [`steup-website`](https://github.com/DishaGoyal16/StepUp/tree/steup-website) | React-based interactive web dashboard. |
| [`App`](https://github.com/DishaGoyal16/StepUp/tree/App) | Earlier Flutter prototype. |
| [`Backend`](https://github.com/DishaGoyal16/StepUp/tree/Backend) | Initial Node.js backend scaffold. |
| [`Frontend`](https://github.com/DishaGoyal16/StepUp/tree/Frontend) | Initial frontend placeholder. |
| [`Team_Website`](https://github.com/DishaGoyal16/StepUp/tree/Team_Website) | Project website, presentations, and UML diagrams. |

> **Note:** `Complete_Flutter_App` is the primary application development branch.

---

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone --branch Complete_Flutter_App https://github.com/DishaGoyal16/StepUp.git
```

### 2. Navigate to the Project

```bash
cd StepUp
```

### 3. Explore the Documentation

Before running the application, refer to:

- [Application README](https://github.com/DishaGoyal16/StepUp/blob/Complete_Flutter_App/README.md)
- [Firebase Setup Guide](https://github.com/DishaGoyal16/StepUp/blob/Complete_Flutter_App/FIREBASE_SETUP.md)
- [Demo Guide](https://github.com/DishaGoyal16/StepUp/blob/Complete_Flutter_App/DEMO_GUIDE.md)
- [Testing Guide](https://github.com/DishaGoyal16/StepUp/blob/Complete_Flutter_App/TESTING_GUIDE.md)
- [Implementation Progress](https://github.com/DishaGoyal16/StepUp/blob/Complete_Flutter_App/IMPLEMENTATION_PROGRESS.md)
- [Known Limitations](https://github.com/DishaGoyal16/StepUp/blob/Complete_Flutter_App/KNOWN_LIMITATIONS.md)

### 4. Firebase Configuration

The repository does not contain private Firebase credentials.

For local demonstrations, the project provides a Firebase Emulator Suite workflow.

For remote deployment, configure your Firebase project, deploy the required rules and functions, and validate the deployment.

---

## 🌐 Web Dashboard

StepUp also includes a separate web dashboard built using React, Vite, and TypeScript.

To run it locally:

```bash
git clone --branch steup-website https://github.com/DishaGoyal16/StepUp.git StepUp-Website

cd StepUp-Website

npm run install:all

npm run dev
```

Open:

`http://localhost:5173`

The dashboard provides demonstration interfaces for:

- Activity History
- Buddy Discovery
- Fitness Challenges
- Step Battles
- Leaderboards
- Rewards
- Profile Settings
- Authentication Flows

**Note:** The web dashboard currently uses demonstration data. Genuine verified-step processing and the integrated production backend architecture belong to the Android/Firebase application.

---

## 🧪 Testing & Validation

The project includes testing across multiple layers:

- Flutter application tests.
- Android device integration tests.
- Kotlin step-engine regression tests.
- Backend function tests.
- Firebase security-rule tests.

The genuine-step engine has been tested against recorded motion data, including phone-shaking recordings that were rejected.

Walking detection can still vary depending on device model, carrying position, and motion pattern. The current implementation is an engineering prototype, not a universal accuracy certification.

---

## 📑 Project Documentation

| Document | Description |
|---|---|
| 📘 [Final Project Report](https://github.com/DishaGoyal16/StepUp/blob/main/docs/final_project_report.pdf) | Complete project documentation. |
| 📅 [Gantt Chart](https://github.com/DishaGoyal16/StepUp/blob/main/docs/gantt_chart.pdf) | Project planning and timeline. |

---

## 🔄 Development Workflow

1. `main` – Repository documentation and final deliverables.
2. `Complete_Flutter_App` – Primary mobile application development.
3. `steup-website` – Web dashboard development.
4. `Team_Website` – Presentations and architecture material.
5. `App`, `Backend`, and `Frontend` – Historical development branches.

---

## 🔒 Project Scope

StepUp is designed for campus fitness, community engagement, and academic evaluation.

All friendly competitions use virtual points.

**No real-money deposits, withdrawals, or gambling features are included.**

---

<div align="center">

## 💚 Step Up. Stay Active. Grow Together.

**Made for the Thapar Student Community**

<br/>

**Project Lead: Bhavya Jindal**

*Turning everyday steps into a stronger campus community.*

</div>
