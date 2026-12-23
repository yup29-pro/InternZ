<p align="center">
  <img src="visuals/internz_app_icon.png" alt="InternZ! Logo" width="110" />
</p>

<h1 align="center">InternZ!</h1>

<p align="center">
  <strong>Skills over scores.</strong><br/>
  A skill-matched internship discovery and AI voice mock-interview app built with Flutter, Serverpod Cloud, PostgreSQL, and Gemini.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-Android%20%7C%20Mobile-02569B?logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Backend-Serverpod%20Cloud-1E1E1E?logo=dart&logoColor=C6FF00" alt="Serverpod" />
  <img src="https://img.shields.io/badge/Database-PostgreSQL-336791?logo=postgresql&logoColor=white" alt="PostgreSQL" />
  <img src="https://img.shields.io/badge/AI-Gemini%20API-7B61FF?logo=googlegemini&logoColor=white" alt="Gemini" />
</p>

---

## 📸 Visual Walkthrough & UI Gallery

*Captured directly from the live Flutter application running on a physical Android device (Vivo V2065) and Serverpod Cloud.*

### 1. Splash & Onboarding
*Animated dark-mode launch screen with a spinning violet-to-lime ring while Serverpod checks auth state, followed by 3 swipeable onboarding slides introducing the **skills-over-scores** philosophy.*

<p align="center">
  <img src="visuals/Splash_Screen.png" width="180" />
  <img src="visuals/Onboarding_Screen1.png" width="180" />
  <img src="visuals/Onboarding_Screen2.png" width="180" />
  <img src="visuals/Onboarding_Screen3.png" width="180" />
</p>

### 2. Authentication (Login & Sign Up)
*Serverpod Auth / IDP email-password login and OTP-verified registration backed by PostgreSQL.*

<p align="center">
  <img src="visuals/Login.png" width="200" />
  <img src="visuals/Signup.png" width="200" />
</p>

### 3. Home Dashboard, Internship Feed & Job Detail
*Central dashboard with live **Readiness Score**, **XP**, **Streak**, and **Application Tracker**, paired with India-focused INR internship listings, dynamic filters, and direct company **Apply** redirects.*

<p align="center">
  <img src="visuals/Home.png" width="200" />
  <img src="visuals/Feed.png" width="200" />
  <img src="visuals/Job_Descrption.png" width="200" />
</p>

### 4. Train, Voice Mock Interview & Gemini Evaluation
*Pick profile roles/skills or custom topics, launch mocks from Saved roles, transcribe answers live with on-device STT, and receive honest Gemini AI scoring and XP updates.*

<p align="center">
  <img src="visuals/Train.png" width="150" />
  <img src="visuals/Vocie_Interview.png" width="150" />
  <img src="visuals/Voice_Interview(STT).png" width="150" />
  <img src="visuals/Evaluation_Preview.png" width="150" />
  <img src="visuals/Feedback.png" width="150" />
</p>

### 5. Profile & Projects CRUD
*Persistent avatar upload, **Target Roles**, **Skills**, full **Projects CRUD** with external links, and dynamic stats-driven badges.*

<p align="center">
  <img src="visuals/Profile.png" width="220" />
</p>

### 6. Full UI/UX Canvas
<p align="center">
  <img src="visuals/UI-UX.png" alt="InternZ! Full UI/UX System" width="100%" />
</p>

> **Demo Video:** *Coming soon — walkthrough video will be linked here after upload.*

---

## 🧭 1. User Flow Diagram

```mermaid
flowchart LR
    A[Splash Screen] --> B[Onboarding 1 → 2 → 3]
    B --> C[Login / Sign Up\nOTP Auth]
    C --> D[Home Dashboard\nXP · Streak · Tracker]
    D --> E[Internship Feed\nINR Roles]
    E --> F[Job Description]
    F -->|Apply| G[External Company\nCareers Page]
    F -->|Practice for this role| H[Train Hub]
    D --> H
    H --> I[Voice Mock Interview\n+ Live STT]
    I --> J[Gemini Evaluation\nOrbital Buffer]
    J --> K[Feedback Summary\nHonest Score & XP]
    K -->|Updates Postgres Stats| D
    D --> L[Profile\nRoles · Skills · Projects CRUD]
```

## 🏗️ 2. Core Architecture Diagram (Serverpod at the Center)

```mermaid
flowchart TB
    subgraph Client ["📱 Flutter Mobile App (Vivo V2065 / Android)"]
        UI["UI Layer\nSplash · Home · Feed · Job Detail · Train · Profile"]
        STT["speech_to_text\nLive Voice Transcription"]
        Local["image_picker + shared_preferences\nPersistent Avatar"]
        Launch["url_launcher\nExternal Careers & Project Links"]
    end

    subgraph Serverpod ["⚡ Serverpod Monolith (Deployed on Serverpod Cloud)"]
        RPC["Type-Safe RPC Layer\nhello_serverpod_client"]
        Auth["Serverpod Auth / IDP\nOTP Verification (Server Logs)"]
        JobsEP["jobs / feed Endpoint\nAuto-Seed INR Roles & Per-Job applyUrl"]
        ProfileEP["profile Endpoint\nTarget Roles · Skills · Projects JSON CRUD"]
        InterviewEP["interview Endpoint\nTopic Questions · Honest Scoring · XP"]
        Secrets["scloud Environment Secrets\nGemini API Key & Prod Config"]
    end

    subgraph Data ["🗄️ Cloud Database & External Services"]
        PG[("Managed PostgreSQL\n(Serverpod Cloud)\nUsers · Jobs · Applications · Sessions · Stats")]
        Gemini["Google Gemini API\nTranscript Grading & Feedback"]
        Careers["Company Careers Pages\nRazorpay · Thales · Cisco · Palo Alto"]
    end

    UI <-->|"Strongly Typed Dart RPC"| RPC
    STT --> UI
    UI --> Local
    UI -->|"Open applyUrl / project link"| Launch --> Careers

    RPC --> Auth
    RPC --> JobsEP
    RPC --> ProfileEP
    RPC --> InterviewEP
    Secrets --> InterviewEP

    Auth <--> PG
    JobsEP <--> PG
    ProfileEP <--> PG
    InterviewEP <--> PG
    InterviewEP <-->|"Server-Side Evaluation"| Gemini
```

---

## ⚙️ Why Serverpod?

Serverpod is the single type-safe Dart backbone powering **InternZ!**:

- **Compile-Time Safe APIs:** Models defined in `.spy.yaml` auto-generate `hello_serverpod_client`, eliminating manual JSON parsing and REST contract drift.
- **Managed Cloud PostgreSQL & Migrations:** Schema updates are versioned via Serverpod migrations and hosted automatically alongside the server on Serverpod Cloud (`scloud`).
- **Built-In Auth & Secret Management:** OTP-based identity management links every session to a PostgreSQL user record, while API keys (like Gemini) stay safely inside `scloud` environment secrets—never inside the APK.
- **Full-Stack Dart:** Sharing one language across `hello_serverpod_flutter` and `hello_serverpod_server` keeps iteration fast and clean.

---

## 🧰 Detailed Tech Stack

| Layer | Technology | Role in InternZ! |
| :--- | :--- | :--- |
| **Frontend** | Flutter (Dart) | Cross-platform dark-mode UI tested on physical Android (Vivo V2065) |
| **Backend** | Serverpod | Type-safe RPC monolith, endpoint routing, code generation |
| **Cloud Hosting** | Serverpod Cloud (`scloud`) | Hosted backend server, managed PostgreSQL, production secrets |
| **Database** | PostgreSQL | Stores users, jobs, applications, profiles, projects, mock sessions, XP, streaks |
| **Schema / ORM** | Serverpod `.spy.yaml` + Migrations | Versioned database tables and automatic migrations |
| **Auth** | Serverpod Auth / IDP | Login, signup, OTP verification (captured in server logs), session persistence |
| **AI Layer** | Google Gemini API | Server-side interview answer evaluation, honest scoring, and feedback |
| **Voice Capture** | `speech_to_text` | On-device real-time speech-to-text during mock interviews |
| **External Links** | `url_launcher` | Opens company careers (`applyUrl`) and user project links externally |
| **Avatar Storage** | `image_picker` + `shared_preferences` | Picks and persists user profile photo across app restarts |
| **Animations** | `CustomPainter` + `AnimationController` | Spinning violet-to-lime splash ring & pulsing Gemini analyzing orbital loader |

---

## 🚀 How to Set Up & Run Locally

### 1. Backend (`hello_serverpod_server`)
```powershell
cd hello_serverpod_server
dart pub get
serverpod generate
dart bin/main.dart
```

### 2. Deploy Backend to Serverpod Cloud (Optional)
```powershell
cd hello_serverpod_server
scloud deploy
```

### 3. Frontend (`hello_serverpod_flutter`)
```powershell
cd ../hello_serverpod_flutter
flutter pub get
flutter run
```

---

## 👨‍💻 Author

**Yashwanth** ([@yup29-pro](https://github.com/yup29-pro))  
Made with love ❤️
