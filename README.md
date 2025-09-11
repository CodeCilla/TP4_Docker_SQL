# Data persistence with PostgreSQL and Docker

## Add a PostgreSQL database to a Node.js API

**Author :** Priscilla

---

## init.sql in db-init

The file 'init.sql' initializes the database

- creating the 'tasks' table
- inserting data to get started quickly.

---

## Docker compose Setup

The project uses **Docker Compose** to run two main services

- A **PostgreSQL database** (`db`)
- An **API service** (`api`)

### How it works

- The **database service** starts, runs init.sql, and becomes available on port **5432**.
- The **API service** connects to the database through the network and exposes its API on port **3000**.
- **volumes** make database data persists across restarts.
- **healthcheck** ensures the API won’t crash trying to connect before the database is ready.
- **Network** connect API to database to make them communicate internally

---

## config.js

This file is the database connection module for the API.
It creates and testes a connection pool and exported it for use in the API.

---

## server.js

This file define the API endpoints for the tasks table.

- **Create** new tasks
- **Read** existing tasks
- **Update** tasks
- **Delete** tasks

## Dockerfile

When the project is build and run
a node.js environment is created
The API files are copied and dependencies are installed into the container
The API is launched with npm start on port 3000

## Run the API

Open docker desktop
In terminal run docker compose up --build -d

---

## Test the API

Once the containers are running, the API will be available at:  
[http://localhost:3000](http://localhost:3000)

### Endpoints

- **GET /tasks** → Fetch all tasks
- **POST /tasks** → Add a new task
- **PUT /tasks/:id** → Update an existing task
- **DELETE /tasks/:id** → Delete a task

### Example Requests

**Get all tasks**
Method GET on 127.0.0.1:3000/tasks

**Add a new task**
Method POST on 127.0.0.1:3000/tasks

- Header : "Content-Type: application/json"
- Body : {"title": "My new task"} (JSON)

**Update a task**
Method PUT on 127.0.0.1:3000/tasks/:id

- Header : "Content-Type: application/json"
- Body : {"title": "My new task", "completed": true} (JSON)

**Delete a task**
Method Delete on 127.0.0.1:3000/tasks/:id
