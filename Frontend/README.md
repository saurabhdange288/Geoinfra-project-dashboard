# GeoInfra Project Dashboard

A full-stack web-based dashboard for monitoring water pipeline infrastructure projects. It provides project-wise progress reports, planned vs. completed pipeline lengths, pending work, and overall project performance.

## Project Overview

The GeoInfra Project Dashboard helps monitor multiple infrastructure projects by presenting important project progress information in a simple and interactive interface.

It connects a React frontend with a FastAPI backend and a PostgreSQL database to retrieve and display live project information.

## Technologies Used

**Frontend**
- React.js
- JavaScript
- HTML5
- CSS3
- Vite

**Backend**
- Python
- FastAPI
- Uvicorn

**Database**
- PostgreSQL
- SQL

**Tools**
- Visual Studio Code
- Git and GitHub
- pgAdmin 4

## Features

- Project-wise progress monitoring.
- Total number of projects and pipelines.
- Planned pipeline length.
- Completed pipeline length.
- Pending pipeline length.
- Overall project completion percentage.
- Project progress report in tabular format.
- Visual progress bars.
- Highlights projects with less than 50% progress.
- Real-time data retrieval from PostgreSQL through FastAPI APIs.

## Project Structure

```text
Geoinfra_Dashboard/
│
├── Backend/
│   ├── main.py
│   ├── database.py
│   └── requirements.txt
│
├── Frontend/
│   ├── src/
│   │   ├── App.jsx
│   │   ├── App.css
│   │   └── main.jsx
│   ├── package.json
│   └── vite.config.js
│
├── .gitignore
└── README.md
```

## Database

The application uses PostgreSQL with three main tables:

- **Projects:** Stores project details such as project name and location.
- **Pipeline:** Stores pipeline information and planned pipeline length.
- **Pipeline_Progress:** Stores completed pipeline work records.

SQL joins and aggregate functions are used to generate project-wise progress reports.

## Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/saurabhdange288/Geoinfra-project-dashboard.git
cd Geoinfra-project-dashboard
```

### 2. Backend Setup

Open a terminal:

```bash
cd Backend
python -m venv venv
```

Activate the virtual environment on Windows:

```powershell
.\venv\Scripts\Activate.ps1
```

Install dependencies:

```bash
python -m pip install -r requirements.txt
```

Create a `.env` file inside the Backend folder:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=your_database_name
DB_USER=your_postgresql_username
DB_PASSWORD=your_postgresql_password
```

Replace the values with your PostgreSQL database details.

Start the backend server:

```bash
python -m uvicorn main:app --reload
```

Backend API:

`http://127.0.0.1:8000`

API documentation:

`http://127.0.0.1:8000/docs`

### 3. Frontend Setup

Open another terminal:

```bash
cd Frontend
npm install
npm run dev
```

Open the frontend in your browser:

`http://localhost:5173`

## API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/` | Check API status |
| GET | `/api/reports/project-progress` | Fetch project-wise progress |
| GET | `/api/reports/below-50` | Fetch projects below 50% progress |

## Dashboard Screenshots

Add screenshots of your running dashboard here.

Example:

```markdown
![GeoInfra Dashboard](screenshots/dashboard.png)
```

## Learning Outcomes

Through this project, I gained practical experience in:

- Designing relational databases using PostgreSQL.
- Writing SQL queries using JOIN, GROUP BY, SUM and COALESCE.
- Building REST APIs using FastAPI.
- Connecting Python applications with PostgreSQL.
- Developing frontend interfaces using React.
- Fetching backend API data using JavaScript.
- Managing source code using Git and GitHub.

## Author

**Sourabh Dange**

GitHub: https://github.com/saurabhdange288

---

*GeoInfra Project Dashboard – Water Pipeline Infrastructure Monitoring System*
