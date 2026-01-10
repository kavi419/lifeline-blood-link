# 🩸 LifeLine Blood Link

> **A modern, responsive web application connecting blood donors with patients in real-time.**

LifeLine Blood Link is a comprehensive Blood Donation Management System designed to bridge the gap between donors and those in urgent need. Built with a focus on user experience and efficiency, the system features a modern UI, real-time search capabilities, and automated notifications.

---

## 🚀 Key Features

### 👤 For Donors & Users
* **Secure Registration:** Easy sign-up process for donors with validation.
* **Advanced Search:** Find donors instantly filtering by **Blood Group** and **City**.
* **Dark/Light Mode:** Fully persistent theme toggle for better accessibility.
* **Responsive Design:** Optimized for Desktops, Tablets, and Mobile devices using **Bootstrap 5**.

### 🛠 For Admins
* **Interactive Dashboard:** Visual analytics of blood group distribution using **Chart.js**.
* **Donor Management:** View, manage, and delete registered donors.
* **One-Click Notify:** Send professional **HTML Email Notifications** to donors instantly.

---

## 🛠️ Tech Stack

* **Frontend:** JSP (JavaServer Pages), Bootstrap 5, CSS3, JavaScript (ES6)
* **Backend:** Java Servlets (J2EE), JDBC
* **Database:** MySQL
* **Build Tool:** Maven
* **Server:** Apache Tomcat

---

## 📸 Screenshots

| Home Page (Dark Mode) | Admin Dashboard |
|:---:|:---:|
| *(Upload your home page screenshot here)* | *(Upload your dashboard screenshot here)* |

| Donor Search | Mobile View |
|:---:|:---:|
| *(Upload search page screenshot here)* | *(Upload mobile view screenshot here)* |

---

## ⚙️ Installation & Setup

1.  **Clone the Repository**
    ```bash
    git clone [https://github.com/kavi419/lifeline-blood-link.git](https://github.com/kavi419/lifeline-blood-link.git)
    ```

2.  **Database Setup**
    * Create a MySQL database named `lifeline_db`.
    * Import the `database.sql` file provided in the root directory.

3.  **Configure Application**
    * Open `src/main/java/com/lifeline/util/DBConnection.java` and update your MySQL username/password.
    * Open `src/main/java/com/lifeline/util/EmailUtility.java` and configure your SMTP credentials.

4.  **Run the Project**
    * Build using Maven: `mvn clean install`
    * Run on Tomcat Server.
    * Access via: `http://localhost:8080/lifeline`

---

## 👨‍💻 Author

Developed by **Kavindu**
* **University:** SLIIT (Sri Lanka Institute of Information Technology)
* **Focus:** Full Stack Web Development

---

*“Donate Blood, Save Life.”* ❤️
