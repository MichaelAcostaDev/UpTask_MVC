# 📋 UpTask MVC

A task and project management web application built with **PHP using the MVC (Model-View-Controller) architecture**.

The application allows users to create projects, manage tasks, track task status, and organize their work through a simple and structured interface.

## ⭐ Live Demo

🌐 [Live Application](https://uptask-mvc-michaelacostadev.mnz.dom.my.id/)

## ✅ Features

- 🔐 User registration and authentication
- 📁 Project creation and management
- 📝 Task creation and management
- 🔄 Task status tracking
- 👤 User and project ownership
- 🔒 Password hashing
- 📧 Email functionality
- 🗄️ MySQL database integration
- 📱 Responsive web design

## 👾 Technologies

- PHP
- MVC
- MySQL / MariaDB
- HTML5
- CSS3
- JavaScript
- Sass
- Gulp
- NPM
- Composer

## 📌 Demo Account

👤 **Local Demo User**

After importing `database.sql`:

**Email:** demo@uptask.local  
**Password:** Demo-Uptask-2026-A7!xQ2

This account is for local development only. Rotate it again before using the application outside local environments.

## 🧑‍💻 Local installation

### Requirements

- PHP 8.1 or newer, with `mysqli` enabled
- MySQL 8 or MariaDB 10.5 or newer
- Composer
- Node.js 20 or newer and NPM

### 1. Install dependencies

```bash
composer install
npm install
```

### 2. Configure the environment

Copy the example configuration and update its values:

```bash
copy includes\.env.example includes\.env
```

Set `DB_HOST`, `DB_USER`, `DB_PASS`, `DB_NAME`, and `APP_URL` for your MySQL server. Email settings are optional for registration and password recovery; configure valid SMTP credentials or leave the email values disabled.

Never commit `includes/.env`. It is ignored by Git.

### 3. Create the database

Create a database named `uptask_mvc` and import the schema:

```bash
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS uptask_mvc CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql -u root -p uptask_mvc < database.sql
```

On Windows, if `mysql` is not available in `PATH`, run the command with MySQL's full executable path or import `database.sql` through phpMyAdmin.

### 4. Build assets

```bash
npm run build
```

For automatic rebuilds while developing styles or JavaScript:

```bash
npm run dev
```

### 5. Start the application

From the project root:

```bash
php -S localhost:3000 -t public
```

Open `http://localhost:3000`.

## 🧑‍💻 Author

**Michael Acosta**

🔗 [LinkedIn](https://www.linkedin.com/in/michael-acosta-dev/)
