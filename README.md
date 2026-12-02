
# Personal Income and Expense Management System

## Project Description

A simple web-based application developed using Python Flask, HTML, and MySQL. It allows users to manage their income, expenses, current balance, and transaction history.

## Technologies Used

- Python
- Flask
- HTML
- MySQL
- XAMPP (MySQL Database)
- Python Virtual Environment (venv)

## Project Structure

```text
Income-Expense-Management/
│
├── app.py
├── venv/
├── templates/
│   ├── index.html
│   ├── login.html
│   ├── signin.html
│   ├── hist.html
│   └── other.html
│
└── README.md
```

## Features

- User Registration
- User Login and Logout
- Add Income
- Add Expenses
- Automatic Balance Calculation
- View Current Balance
- Transaction History
- Financial Feed Updates

## Requirements

- Python 3.x
- XAMPP
- MySQL
- VS Code
- Web Browser

## Installation and Setup

### 1. Clone or Download the Project

Download the project and open its folder in VS Code.

### 2. Create Virtual Environment

```bash
python -m venv venv
```

### 3. Activate Virtual Environment

For Windows:

```bash
venv\Scripts\activate
```

### 4. Install Required Packages

```bash
pip install flask
pip install mysql-connector-python
```

### 5. Start MySQL Using XAMPP

1. Open XAMPP Control Panel.
2. Start MySQL.
3. Open phpMyAdmin.

```text
http://localhost/phpmyadmin/
```

### 6. Create Database

Create a database named:

```sql
CREATE DATABASE crud;
```

Create the required tables:

```sql
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    password VARCHAR(100)
);

CREATE TABLE total (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    amt INT,
    reason VARCHAR(255),
    val INT
);

CREATE TABLE feed (
    id INT AUTO_INCREMENT PRIMARY KEY,
    feed VARCHAR(255)
);
```

### 7. Database Configuration

Configure the MySQL connection in `app.py`:

```python
def get_db():
    return mysql.connector.connect(
        host="localhost",
        port=3307,
        user="root",
        password="",
        database="crud"
    )
```

### 8. Run the Application

Activate the virtual environment and execute:

```bash
python app.py
```

### 9. Open in Browser

```text
http://127.0.0.1:5000/
```

## Application Modules

| Module | Description |
|---|---|
| Registration | Create a new account |
| Login | User authentication |
| Income | Add income details |
| Expense | Add expense details |
| Balance | Calculate available balance |
| History | View transaction records |
| Feed | View financial updates |
| Logout | End user session |

## Future Enhancements

- CSS-based user interface
- Monthly financial reports
- Expense category management
- Graphical analysis
- PDF report generation
- Password encryption

## Project Information

- **Project:** Personal Income and Expense Management System
- **Backend:** Python Flask
- **Frontend:** HTML
- **Database:** MySQL
- **Database Management:** XAMPP / phpMyAdmin
- **Environment:** Python venv
- **Local URL:** http://127.0.0.1:5000/
