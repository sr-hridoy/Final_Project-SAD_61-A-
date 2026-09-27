# Hospital Patient Management App

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)

A cross-platform Flutter application developed as a foundational academic project for hospital patient record management. The application uses **Supabase** as the backend to provide user authentication and database operations, allowing authorized users to manage patient information from their devices.

---

## 🎓 Academic Project

| Information | Details |
|---|---|
| **Department** | Computer Science and Engineering |
| **University** | Leading University |
| **Project Type** | Academic Mobile Application |
| **Target Platform** | Android |
| **Frontend** | Flutter & Dart |
| **Backend** | Supabase |

---

## 🚀 Features

### 🔐 User Authentication

- User registration using email and password
- User login using Supabase Authentication
- Secure authentication through Supabase Auth

### 🏥 Patient Records

- Add new patient records
- View patient information
- Edit existing patient information
- Store patient name, email, age, and medical notes

### ♻️ Soft Deletion & Recovery

- Safely remove patient records using soft deletion
- Deleted records are not immediately removed from the database
- Provides an **Undo** action to help prevent accidental deletion

### 🔄 Data Synchronization

- Patient data is retrieved from the Supabase database
- Pull-to-refresh functionality updates the patient list
- Database changes can be reflected in the application

### 🎨 User Interface

- Built using Flutter's Material 3 design system
- Clean and simple interface
- Responsive layout for mobile devices

---

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| **Flutter** | Cross-platform application framework |
| **Dart** | Programming language |
| **Supabase** | Backend platform |
| **PostgreSQL** | Database |
| **Supabase Auth** | User authentication |
| **Material 3** | User interface design |

---

## 📋 Prerequisites

Before running the project, make sure you have:

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed and configured
- Dart SDK installed with Flutter
- An active internet connection
- A Supabase project
- Android Studio or another Flutter-supported development environment

---

## ⚙️ Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/sr-hridoy/hospital-patient-manager.git
cd hospital-patient-manager

### 2. Install Dependencies

Run the following command from the project directory:

```bash
flutter pub get
```

### 3. Database Setup

Create a Supabase project and open the **SQL Editor**.

Execute the following SQL commands to create the required database schema and tables:

```sql
-- Create schema if it does not exist
CREATE SCHEMA IF NOT EXISTS hospital_app;

-- Create profiles table
-- Links user profiles with Supabase Authentication
CREATE TABLE hospital_app.profiles (
  id UUID REFERENCES auth.users(id) PRIMARY KEY,
  first_name TEXT,
  last_name TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create patients table
CREATE TABLE hospital_app.patients (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  email TEXT,
  age INT,
  notes TEXT,
  is_deleted BOOLEAN DEFAULT FALSE,
  deleted_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 4. Configure Supabase

Connect the Flutter application to your Supabase project using your project's:

- **Supabase Project URL**
- **Supabase Anon/Public Key**

Make sure the required Supabase configuration is correctly added to the project before running the application.

### 5. Run the Application

Connect an Android device or start an Android emulator, then run:

```bash
flutter run
```

---

## 📂 Project Overview

The application follows a simple structure where:

- **Flutter** handles the user interface and application logic.
- **Dart** is used to implement the application functionality.
- **Supabase Auth** handles user authentication.
- **PostgreSQL** stores user profile and patient information.
- **Supabase** provides communication between the Flutter application and the database.

---

## 🗃️ Database Structure

### Profiles Table

The `profiles` table stores basic information related to authenticated users.

| Column | Type | Description |
|---|---|---|
| `id` | UUID | User ID linked to Supabase Auth |
| `first_name` | TEXT | User's first name |
| `last_name` | TEXT | User's last name |
| `created_at` | TIMESTAMPTZ | Profile creation time |

### Patients Table

The `patients` table stores the patient records managed by the application.

| Column | Type | Description |
|---|---|---|
| `id` | UUID | Unique patient ID |
| `first_name` | TEXT | Patient's first name |
| `last_name` | TEXT | Patient's last name |
| `email` | TEXT | Patient's email |
| `age` | INT | Patient's age |
| `notes` | TEXT | Medical notes |
| `is_deleted` | BOOLEAN | Soft-deletion status |
| `deleted_at` | TIMESTAMPTZ | Deletion timestamp |
| `created_at` | TIMESTAMPTZ | Record creation time |

---

## 🔒 Data Management

The application uses a **soft deletion** approach for patient records.

Instead of immediately removing a patient from the database, the application can mark the record as deleted using:

```text
is_deleted = TRUE
```

The deletion time can also be stored using:

```text
deleted_at
```

This approach helps reduce the risk of accidental permanent data loss and allows deleted records to be handled separately.

---

## 📱 Platform

The application is primarily designed and tested as an **Android mobile application** using Flutter.

Flutter also provides the foundation for cross-platform development if the project is later extended to other supported platforms.

---

## 👨‍💻 Author

**Md. Shaifur Rahman Hridoy**

B.Sc. in Computer Science and Engineering  
Leading University

---

## 📄 Project Status

This project was developed as an **academic project** to practice Flutter application development, Supabase integration, authentication, database operations, and CRUD-based patient management.
