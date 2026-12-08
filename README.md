# Authentication System

A full-stack web application that provides user authentication and role-based access management. The project uses a Next.js frontend, Node.js backend, and MySQL database.

## 🚀 Tech Stack

**Frontend**
- Next.js
- React.js
- JavaScript
- CSS

**Backend**
- Node.js
- Express.js
- MySQL
- dotenv

**Database**
- MySQL

## 📁 Project Structure

```text
authentication/
│
├── backend/
│   ├── routes/
│   ├── database/
│   ├── app.js
│   ├── db.js
│   ├── package.json
│   └── .env
│
├── frontend/
│   ├── app/
│   ├── components/
│   ├── public/
│   └── package.json
│
├── database/
│   └── schema.sql
│
├── .gitignore
└── README.md
```

## ✨ Features

- User authentication system
- Role-based user management
- Separate customer, employee, and admin roles
- MySQL database integration
- Backend API using Express.js
- Frontend interface using Next.js
- Environment variable configuration for database credentials

## ⚙️ Installation and Setup

### 1. Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
cd authentication
```

### 2. Backend Setup

Navigate to the backend directory:

```bash
cd backend
npm install
```

Create a `.env` file in the backend directory:

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=all_in_one_service
```

Start the backend server:

```bash
node app.js
```

### 3. Database Setup

Open MySQL and execute the database schema:

```sql
CREATE DATABASE all_in_one_service;
```

Then import or execute the SQL statements from:

```text
database/schema.sql
```

### 4. Frontend Setup

Open another terminal:

```bash
cd frontend
npm install
npm run dev
```

The frontend will be available at:

http://localhost:3000

## 🔐 Environment Variables

Keep your credentials and sensitive information inside `.env` files.

**Important:** Never commit `.env` files, database passwords, or API secrets to GitHub.

## 🛠️ Development

The frontend and backend are maintained separately, allowing independent development and easier project management.

## 📌 Future Improvements

- Password hashing and improved credential security
- JWT-based authentication
- Email verification
- Password reset functionality
- Enhanced role-based access control
- Improved UI and user experience

## 👨‍💻 Author

**Arpit Singh**

B.Tech – Computer Science and Engineering  
Manipal University Jaipur

