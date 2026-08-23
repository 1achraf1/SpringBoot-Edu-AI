# 🎓 Pedagogy AI - SpringBoot Educational Platform

[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.3.6-6DB33F?style=for-the-badge&logo=springboot&logoColor=white)](https://spring.io/projects/spring-boot)
[![Java](https://img.shields.io/badge/Java-17-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)](https://www.oracle.com/java/)
[![Google Gemini](https://img.shields.io/badge/AI-Google%20Gemini-4285F4?style=for-the-badge&logo=googlegemini&logoColor=white)](https://ai.google.dev/)
[![Security](https://img.shields.io/badge/Spring%20Security-6.0-6DB33F?style=for-the-badge&logo=springsecurity&logoColor=white)](https://spring.io/projects/spring-security)
[![Database](https://img.shields.io/badge/Database-H2%20File-blue?style=for-the-badge)](https://www.h2database.com/)

**SpringBoot-Edu-AI** is an educational web application built with **Spring Boot 3** and integrated with **Google Gemini Generative AI** & **RAG (Retrieval-Augmented Generation)**. It empowers teachers to manage courses and generate automated, course-grounded quizzes while providing students with interactive assessments, real-time performance analytics, and personalized feedback.

---

## 🌟 Key Features

### 🧠 Generative AI & RAG Engine
- **Course-Grounded Quiz Generation**: Breaks course content into chunked text representations (`CourseChunk`) and uses RAG to ground generated questions in actual class material.
- **Google Gemini API Integration**: Direct integration via `GeminiService` & `AiAgentService` for automated multi-choice question generation.
- **Fault-Tolerant Architecture**: Built-in fallback mock service (`MockQuizService`) ensures seamless operation even if offline or API limits are reached.

### 👥 Role-Based Access Control (RBAC)
- 🛡️ **Super Admin (`ADMIN`)**: System-wide analytics dashboard, full management of teachers and students, platform oversight.
- 👨‍🏫 **Teacher (`TEACHER`)**: Course creation, content uploading, student enrollment, AI quiz previewing, and class performance tracking.
- 🎓 **Student (`STUDENT`)**: Course catalog browsing, interactive quiz taking, immediate scoring with explanations, rank tracking, and analytics.

### 📊Analytics Dashboard
- Comprehensive metrics for course completion rates, average scores, student ranking leaderboard, and activity trends.

---

## 🖼️ Application Screenshots

### 📚 Courses
![Course Management](images/courses.png)

### 📝 AI-Powered Quiz Interface
![Quiz System](images/quiz.png)

---

## 🏗️ Technology Stack

| Layer | Technology |
| :--- | :--- |
| **Backend Framework** | Spring Boot 3.3.6 (Java 17) |
| **Security** | Spring Security 6 (Role-Based Authentication) |
| **Persistence** | Spring Data JPA / Hibernate, H2 Persistent File DB |
| **AI Integration** | Google Gemini API (v1beta), Spring AI BOM |
| **Frontend Template Engine** | Thymeleaf + HTML5 + CSS3 (Futuristic Dark Theme) |
| **Build Tool** | Apache Maven |

---

## 🚀 Getting Started

### 📋 Prerequisites
- **JDK 17** or higher installed
- **Maven 3.8+** (or use the included `./mvnw` wrapper)
- **Google Gemini API Key** (optional, fallback mode available)

### ⚙️ Configuration

Set your Google AI Studio API key in `src/main/resources/application.properties`:

```properties
# Google Gemini API Configuration
gemini.api.key=YOUR_GEMINI_API_KEY
gemini.api.url=https://generativelanguage.googleapis.com/v1beta/models/
```

### 🏃 Running the Application

1. **Clone the repository:**
   ```bash
   git clone https://github.com/KASSIMI-Achraf/SpringBoot-Edu-AI.git
   cd SpringBoot-Edu-AI
   ```

2. **Option A: Run with Docker Compose (Recommended)**
   ```bash
   docker compose up -d --build
   ```

3. **Option B: Run with Docker CLI directly**
   ```bash
   docker build -t pedagogy-ai .
   docker run -d -p 8080:8080 -e GEMINI_API_KEY="YOUR_KEY" --name pedagogy-ai-app pedagogy-ai
   ```

4. **Option C: Run using local Maven Wrapper**
   ```bash
   ./mvnw spring-boot:run
   ```

5. **Access the application in your browser:**
   - **Web App:** [http://localhost:8080](http://localhost:8080)
   - **H2 Database Console:** [http://localhost:8080/h2-console](http://localhost:8080/h2-console)

---

## 🔑 Default Demo Credentials

The platform initializes default seed accounts automatically on startup:

| Role | Username | Email | Default Password |
| :--- | :--- | :--- | :--- |
| **Super Admin** | `admin` | `admin@gmail.com` | `admin123` |
| **Teacher** | `teacher1` | `teacher1@gmail.com` | `password` |
| **Student** | `student1` | `student1@gmail.com` | `password` |

---

## 📁 Project Directory Structure

```
pedagogyai/
├── images/                        # Demo screenshots (courses.png, quiz.png)
├── data/                          # H2 persistent database store
├── src/
│   ├── main/
│   │   ├── java/com/ensamai/pedagogy/
│   │   │   ├── config/            # Security & Data Initializer
│   │   │   ├── controller/        # Auth, Admin, Teacher, Student & Quiz Controllers
│   │   │   ├── dto/               # Analytics & Quiz Data Transfer Objects
│   │   │   ├── model/             # JPA Entities (AppUser, Course, Question, QuizResult, etc.)
│   │   │   ├── repository/        # Spring Data JPA Repositories
│   │   │   └── service/           # AI Engine, RAG, Analytics, and Business Logic
│   │   └── resources/
│   │       ├── static/            # CSS styles and JavaScript interactions
│   │       ├── templates/         # Thymeleaf view templates
│   │       └── application.properties
└── pom.xml                        # Maven dependencies configuration
```

---

## 📄 License

Distributed under the MIT License.
