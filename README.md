# CAMPUSLY — Online Course Registration & Management System

> Your Campus. Your Courses. Your Future.

CAMPUSLY is a Java-based web application designed to simplify
student course discovery, registration, and administration.
It provides a centralized platform for students to explore
courses and manage enrollments, while administrators manage
course information and monitor registrations.

## Features

### Student
- Student registration and login
- Browse available courses
- Search and filter courses
- Sort courses by name and seat availability
- Enroll in courses
- View personal registrations

### Administrator
- Secure administrator authentication
- Admin dashboard
- Add, update, and delete courses
- Monitor course availability
- View registration information

### Technical Highlights
- JDBC with DAO architecture
- PreparedStatement for database operations
- Transaction management for course enrollment
- Password hashing
- Java Collections and Streams
- Servlet-based request handling
- JSP, JSTL and Expression Language
- Session-based authentication
- jQuery-based frontend interactions
- MVC architecture

## Technology Stack

| Layer | Technology |
|---|---|
| Backend | Java 21 |
| Web | Jakarta Servlets, JSP |
| Database | MySQL |
| Database Connectivity | JDBC |
| Frontend | HTML, CSS, JavaScript, jQuery |
| View Technology | JSTL, EL |
| Build Tool | Maven |
| Server | Apache Tomcat 10 |
| IDE | Visual Studio Code |

## Project Architecture

CAMPUSLY follows the MVC pattern:

- Model: Represents students, courses and registrations.
- View: JSP pages render the user interface.
- Controller: Servlets process requests and coordinate operations.
- DAO: Handles database operations.
- Service: Contains application-level business logic.
- Util: Provides database connectivity and password utilities.

## Database

Database name: `campusly_db`

Main tables:
- students
- courses
- registrations
- admins

## Getting Started

### Prerequisites
- JDK 21
- Apache Maven
- MySQL Server
- Apache Tomcat 10.1
- Visual Studio Code or another Java IDE

### Setup
1. Clone this repository.
2. Create the MySQL database `campusly_db`.
3. Create the required database tables.
4. Configure the `CAMPUSLY_DB_PASSWORD` environment variable.
5. Build the project using Maven:

   `mvn clean package`

6. Deploy `target/campusly.war` to Tomcat's `webapps` directory.
7. Start Tomcat.
8. Open `http://localhost:8080/campusly/`.

## Security

- Passwords are stored as salted PBKDF2 hashes.
- SQL queries use PreparedStatement.
- Enrollment uses database transactions.
- Local credentials must be configured through environment variables.

## Project Status

Under development. Features and documentation will be
updated as the project evolves.

## Author

Developed as an Advanced Java academic mini project.
