# Team Directory Application

A full-stack web application for managing and searching employee information, built with React (frontend) and ColdFusion (backend).

## Features
- Display all employees in a responsive card layout
- Search employees by name (first or last name)
- Clean, modern UI with hover effects
- Error handling and loading states
- CORS-enabled API endpoints
x
## Prerequisites
1. ColdFusion 2021 or later
2. Node.js 16+ and npm
3. SQLite (or compatible database)

## Installation & Setup

### 1. Database Setup
1. Install SQLite Browser from https://sqlitebrowser.org/
2. Open DB Browser → New Database → Save as `employees.db`
3. Go to Execute SQL tab
4. Copy-paste SQL from `database/employees.sql`
5. Execute and save

### 2. CommandBox Backend Setup
- Install CommandBox
- Download CommandBox from: https://www.ortussolutions.com/products/commandbox#download

- Run the installer with default settings

- Configure the Server
- Navigate to your backend folder:


- cd "C:\Users\[YourUsername]\Desktop\Team-Directory\backend"

- Create server configuration:
# Create server.json with REST mappings


- Start the server:
- server start port=8080

### 3. React Frontend Setup
```bash
# Navigate to frontend folder
cd frontend

# Install dependencies
npm install

# Start development server
npm run dev