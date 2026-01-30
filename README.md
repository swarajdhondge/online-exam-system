# Online Examination System

A web-based exam management platform built in 2016-17 during our diploma at **Government Polytechnic Nashik**. This was our first major collaborative project, and we actually used it to conduct real exams at our college.

## The Story

Back in 2016, me and my friends built this system to automate the entire examination process—from creating question banks to generating randomized exams and auto-grading results. We were young, ambitious, and probably overly caffeinated during those late-night coding sessions in the computer lab.

This wasn't just a college project—we actually deployed it and used it to conduct real exams at our polytechnic. Watching students take exams on our software was surreal. Every bug fix felt critical, every feature launch was celebrated.

The project was originally built with Apache Ant, Oracle Database, and GlassFish Server using NetBeans 8.2. In 2025, I decided to revive it by migrating to modern tools (Maven, PostgreSQL, Tomcat 9) to keep this memory alive and make it runnable again.

## What It Does

- Manage students, subjects, and question banks
- Upload bulk data via Excel (students, questions)
- Define exam patterns (how many 1-mark, 2-mark, 4-mark, 8-mark questions)
- Generate randomized exam papers for each student
- Conduct live exams with real-time answer saving
- Auto-grade and display results instantly

## Tech Stack

**Then (2016-17)**:
- Java 1.8, Apache Ant, NetBeans 8.2
- Oracle Database, GlassFish 4.1.1
- Bootstrap 3, jQuery 2.1.1, Hibernate 5.2.4

**Now (2025)**:
- Java 21, Apache Maven 3.9+
- PostgreSQL 15+, Apache Tomcat 9.0.x
- Same frontend (Bootstrap 3 nostalgia!)

## Setup

### Prerequisites
- Java 21+ ([Adoptium Temurin](https://adoptium.net/))
- Apache Maven 3.9+ ([Download](https://maven.apache.org/download.cgi))
- PostgreSQL 15+ ([Download](https://www.postgresql.org/download/))
- Apache Tomcat 9.0.x ([Download](https://tomcat.apache.org/download-90.cgi))

### Quick Start

1. **Create database**:
   ```sql
   CREATE DATABASE online_exam;
   ```

2. **Configure database credentials**:
   - Copy `src/main/resources/hibernate.cfg.xml.example` to `src/main/resources/hibernate.cfg.xml`
   - Edit `hibernate.cfg.xml` and replace the placeholders:
     - `YOUR_DB_HOST` → `localhost` (for local development)
     - `YOUR_DB_PORT` → `5432` (PostgreSQL default)
     - `YOUR_DB_USERNAME` → Your PostgreSQL username
     - `YOUR_DB_PASSWORD` → Your PostgreSQL password

3. **Build**:
   ```bash
   mvn clean package
   ```

4. **Deploy**: Copy `target/sample_exam.war` to Tomcat's `webapps/` folder

5. **Access**: http://localhost:8080/sample_exam/

First-time users should register an admin account via `AdminRegistration.html`.

See [scripts/README.md](scripts/README.md) for automated deployment on Windows.

## Important Notes

This is a **legacy educational project** from 2016-17. It has known security issues:

- No password hashing (plaintext storage)
- SQL injection risks in HQL queries
- No input validation or CSRF protection
- Deprecated jQuery 2.1.1 with known vulnerabilities

**Don't use this in production without addressing these issues.** It's shared for educational purposes and nostalgia, not for real-world deployment.

**Security improvements made (2025)**:
- Database credentials are now externalized (use `hibernate.cfg.xml.example` as template)
- No hardcoded passwords in source code

## License

Non-Commercial Open Source License. See [LICENSE](LICENSE) for details.

**You may**: Use for education, personal projects, learning
**You may NOT**: Use for commercial purposes or revenue generation

## Memory Lane

This project represents countless hours in the computer lab, debugging sessions over chai, and the thrill of seeing our code run live exams for actual students. It's not perfect—it's got security holes, messy code, and rookie mistakes. But it's **ours**.

We learned about databases, servlets, deployment, and most importantly, teamwork. We argued about variable names, stayed up late fixing bugs, and celebrated when it finally worked. This was the project that made us fall in love with building software.

Years later, looking at this code brings back memories of simpler times—when a working WAR deployment felt like magic, and every successful query was a victory.

---

**Built with determination, caffeine, and friendship at Government Polytechnic Nashik, 2016-17** 🎓

