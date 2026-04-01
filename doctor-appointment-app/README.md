# Doctor Appointment Booking System (JSP + Servlet + MySQL)

This project is a complete beginner-friendly web application using:

- Java (Core)
- JSP & Servlets
- Maven web project
- MySQL database
- Apache Tomcat

## 1. Features

- Add Doctor
- View Doctors
- Book Appointment
- View Appointments
- Cancel Appointment

## 2. Tech Stack

- Java 17+
- Maven 3.8+
- MySQL 8+
- Apache Tomcat 10.1+

## 3. Project Structure

```
doctor-appointment-app/
|-- pom.xml
|-- src/
|   |-- main/
|   |   |-- java/
|   |   |   |-- com/doctorapp/
|   |   |   |   |-- dao/
|   |   |   |   |   |-- DoctorDAO.java
|   |   |   |   |   |-- AppointmentDAO.java
|   |   |   |   |-- model/
|   |   |   |   |   |-- Doctor.java
|   |   |   |   |   |-- Appointment.java
|   |   |   |   |-- servlet/
|   |   |   |   |   |-- DoctorServlet.java
|   |   |   |   |   |-- AppointmentServlet.java
|   |   |   |   |-- util/
|   |   |   |   |   |-- DBConnection.java
|   |   |-- resources/
|   |   |   |-- sql/
|   |   |   |   |-- schema.sql
|   |   |-- webapp/
|   |   |   |-- css/
|   |   |   |   |-- style.css
|   |   |   |-- WEB-INF/
|   |   |   |   |-- web.xml
|   |   |   |-- index.jsp
|   |   |   |-- addDoctor.jsp
|   |   |   |-- viewDoctors.jsp
|   |   |   |-- bookAppointment.jsp
|   |   |   |-- viewAppointments.jsp
```

### Folder Explanation

- `dao`: Database operations (insert, select, delete)
- `model`: Java classes representing table data
- `servlet`: Request handling (controller layer)
- `util`: Utility class for DB connection
- `webapp`: JSP pages and CSS
- `WEB-INF/web.xml`: Servlet mappings and app config

## 4. Database Setup (MySQL)

Run this SQL script in MySQL:

```sql
CREATE DATABASE IF NOT EXISTS doctor_appointment_db;
USE doctor_appointment_db;

CREATE TABLE IF NOT EXISTS doctors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS appointments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    reason VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_doctor
        FOREIGN KEY (doctor_id)
        REFERENCES doctors(id)
        ON DELETE CASCADE
);
```

Same script is also available at:

- `src/main/resources/sql/schema.sql`

## 5. JDBC Configuration

Open `DBConnection.java` and update these values:

- URL
- USERNAME
- PASSWORD

Example:

```java
private static final String URL = "jdbc:mysql://localhost:3306/doctor_appointment_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
private static final String USERNAME = "root";
private static final String PASSWORD = "root";
```

## 6. Servlet Routes

- `GET /doctor?action=add` -> Add doctor form
- `POST /doctor?action=add` -> Save doctor
- `GET /doctor?action=view` -> View doctors

- `GET /appointment?action=book` -> Book form
- `POST /appointment?action=book` -> Save appointment
- `GET /appointment?action=view` -> View appointments
- `GET /appointment?action=delete&id=1` -> Cancel appointment

## 7. Maven Dependencies (`pom.xml`)

Included dependencies:

- `jakarta.servlet-api` (provided)
- `jakarta.servlet.jsp-api` (provided)
- `mysql-connector-j`

Packaging is `war` for Tomcat deployment.

## 8. web.xml Configuration

`web.xml` maps:

- `/doctor` -> `DoctorServlet`
- `/appointment` -> `AppointmentServlet`

Welcome page is `index.jsp`.

## 9. Build and Run (Step-by-Step)

1. Start MySQL and create schema/tables using `schema.sql`.
2. Update DB credentials in `DBConnection.java`.
3. Build WAR:

```bash
mvn -s .\\maven-settings.xml clean package
```

4. Generated WAR file:

```text
target/doctor-appointment-app.war
```

5. Deploy WAR to Tomcat:
   - Copy WAR to `apache-tomcat/webapps/`
   - Start Tomcat

6. Open app in browser:

```text
http://localhost:8080/doctor-appointment-app/
```

## 10. UI Pages

- `index.jsp`: Home page with navigation
- `addDoctor.jsp`: Add doctor form
- `viewDoctors.jsp`: List all doctors
- `bookAppointment.jsp`: Book appointment form
- `viewAppointments.jsp`: List appointments + cancel action

## 11. Notes for Beginners

- Start by adding a few doctors.
- Then book appointments.
- Finally, view and cancel appointments.
- Check server logs if any SQL/connection error happens.

This project intentionally avoids advanced frameworks to keep learning simple.
