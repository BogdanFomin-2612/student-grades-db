# 🎓 Student Grades Database

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-12%2B-336791?logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange)

A small **PostgreSQL** database for a school or university.
It stores teachers, students, subjects and grades, and shows
a full grade report with one query that joins all four tables.

---

## 📑 Contents

- [Features](#-features)
- [Database schema](#-database-schema)
- [Main query](#-main-query)
- [Example result](#-example-result)
- [How to run](#-how-to-run)

---

## ✨ Features

| | |
|---|---|
| 🗂️ **4 related tables** | teachers, students, subjects and grades |
| 🔗 **Foreign keys** | every subject has a teacher, every grade has a student and a subject |
| ✅ **Data check** | a grade can only be from **1 to 5** (`CHECK` constraint) |
| 🏷️ **Window function** | `DENSE_RANK()` gives each student one number in the report |
| 🔁 **Re-runnable script** | drops old tables first, so it can be run many times |
| 🧪 **Test data** | 8 teachers · 22 students · 6 subjects · 132 grades |

---

## 🧩 Database schema

```mermaid
erDiagram
    TEACHERS ||--o{ SUBJECTS : "teaches"
    STUDENTS ||--o{ GRADES : "gets"
    SUBJECTS ||--o{ GRADES : "has"

    TEACHERS {
        serial id PK
        varchar name
    }
    STUDENTS {
        serial id PK
        varchar name
    }
    SUBJECTS {
        serial id PK
        varchar name
        int teacher_id FK
    }
    GRADES {
        serial id PK
        int student_id FK
        int subject_id FK
        int grade
        date date
    }
```

| Table | What it stores |
|---|---|
| `teachers` | Teacher names |
| `students` | Student names |
| `subjects` | Subjects (Matematyka, Programowanie, Bazy danych...) and their teacher |
| `grades` | Grades: which student, which subject, grade 1–5 and date |

---

## 🔍 Main query

One report with the student, subject, teacher, grade and date.
It joins all four tables:

```sql
SELECT
    DENSE_RANK() OVER (ORDER BY s.id) AS student_id,
    s.name AS student_name,
    sub.name AS subject_name,
    t.name AS teacher_name,
    g.grade,
    g.date
FROM grades g
JOIN students s ON g.student_id = s.id
JOIN subjects sub ON g.subject_id = sub.id
JOIN teachers t ON sub.teacher_id = t.id;
```

---

## 📊 Example result

The first rows of the report (132 rows in total):

| student_id | student_name | subject_name | teacher_name | grade | date |
|---:|---|---|---|---:|---|
| 1 | Marek Wenta | Matematyka | Mateusz Polak | 5 | 2024-03-01 |
| 1 | Marek Wenta | Programowanie | Ola Marciniec | 3 | 2024-03-03 |
| 1 | Marek Wenta | Bazy danych | Aleksandra Jankowska | 4 | 2024-03-02 |
| 1 | Marek Wenta | Ekonomia | Dominik Wojciechowski | 2 | 2024-02-29 |
| 1 | Marek Wenta | Dyskretna | Martyna Kaczmarek | 5 | 2024-03-03 |
| 1 | Marek Wenta | Algebra | Filip Tomaszewski | 5 | 2024-03-01 |
| 2 | Max Smirnow | Matematyka | Mateusz Polak | 4 | 2024-03-02 |
| ... | ... | ... | ... | ... | ... |

---

## 🚀 How to run

1. Install **PostgreSQL 12 or newer** (pgAdmin is included in the installer).
2. Open `projectsql.sql` in pgAdmin's Query Tool (or run it with `psql`).
3. Run the whole script — it creates the tables, adds the test data and shows the report.

```bash
psql -U postgres -d postgres -f projectsql.sql
```

---

## 📁 Project structure

```
student-grades-db/
├── projectsql.sql   # full script: tables, test data and the report query
└── README.md
```

---

## 👤 Author

**Bohdan Fomin** — [GitHub](https://github.com/BogdanFomin-2612)
