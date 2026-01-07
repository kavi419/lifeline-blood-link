# LifeLine Blood Link

A blood donation management system.

## Prerequisites

Before running the application, ensure you have the following installed:
- **Java 17** or higher
- **Maven**
- **MySQL Server**

## Database Setup

1. Create a MySQL database and tables using the provided script.
2. Open your MySQL client (e.g., Workbench, Command Line).
3. Run the script located at `database_setup.sql`.

   ```sql
   source database_setup.sql;
   ```

   *Note: Ensure your database connection settings (username/password) in `src/main/java/com/lifeline/util/DBConnection.java` match your local MySQL configuration.*

## Running the Application

This project is configured with the Tomcat Maven Plugin for easy execution.

1. Open a terminal in the project root directory.
2. Run the following command:

   ```bash
   mvn jetty:run
   ```

3. Once the server starts, access the application at:

   [http://localhost:8081/lifeline](http://localhost:8081/lifeline)
