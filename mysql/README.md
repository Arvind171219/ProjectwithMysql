# Spring Boot MySQL CRUD Application

## Description
A RESTful API application built with Spring Boot for managing users with MySQL database integration.

## Prerequisites
- Java 17 or higher
- MySQL Server
- Maven 3.6+

## Database Setup
1. Create a MySQL database:
```sql
CREATE DATABASE spring_demo;
```

2. Update database credentials in `src/main/resources/application.properties`:
```properties
spring.datasource.username=root
spring.datasource.password=root
```

## Running the Application
```bash
# Navigate to the project directory
cd mysql

# Run with Maven
./mvnw spring-boot:run

# Or on Windows
mvnw.cmd spring-boot:run
```

The application will start on `http://localhost:8080`

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/users` | Get all users |
| GET | `/api/users/{id}` | Get user by ID |
| GET | `/api/users/email/{email}` | Get user by email |
| POST | `/api/users` | Create new user |
| PUT | `/api/users/{id}` | Update user |
| DELETE | `/api/users/{id}` | Delete user |

## Testing with cURL

### 1. Create a User
```bash
curl -X POST http://localhost:8080/api/users \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john.doe@example.com"
  }'
```

### 2. Get All Users
```bash
curl -X GET http://localhost:8080/api/users
```

### 3. Get User by ID
```bash
curl -X GET http://localhost:8080/api/users/1
```

### 4. Get User by Email
```bash
curl -X GET http://localhost:8080/api/users/email/john.doe@example.com
```

### 5. Update User
```bash
curl -X PUT http://localhost:8080/api/users/1 \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Smith",
    "email": "john.smith@example.com"
  }'
```

### 6. Delete User
```bash
curl -X DELETE http://localhost:8080/api/users/1
```

## Testing with Postman

### Import Collection
1. Open Postman
2. Click "Import" button
3. Choose "Raw text" tab
4. Paste the JSON collection below
5. Click "Continue" and then "Import"

### Postman Collection JSON
```json
{
  "info": {
    "name": "Spring Boot MySQL User API",
    "description": "Collection for testing User CRUD operations",
    "schema": "https://schema.getpostman.com/json/collection/v2.1.0/collection.json"
  },
  "item": [
    {
      "name": "Create User",
      "request": {
        "method": "POST",
        "header": [
          {
            "key": "Content-Type",
            "value": "application/json"
          }
        ],
        "body": {
          "mode": "raw",
          "raw": "{\n  \"name\": \"John Doe\",\n  \"email\": \"john.doe@example.com\"\n}"
        },
        "url": {
          "raw": "http://localhost:8080/api/users",
          "protocol": "http",
          "host": ["localhost"],
          "port": "8080",
          "path": ["api", "users"]
        }
      }
    },
    {
      "name": "Get All Users",
      "request": {
        "method": "GET",
        "header": [],
        "url": {
          "raw": "http://localhost:8080/api/users",
          "protocol": "http",
          "host": ["localhost"],
          "port": "8080",
          "path": ["api", "users"]
        }
      }
    },
    {
      "name": "Get User by ID",
      "request": {
        "method": "GET",
        "header": [],
        "url": {
          "raw": "http://localhost:8080/api/users/1",
          "protocol": "http",
          "host": ["localhost"],
          "port": "8080",
          "path": ["api", "users", "1"]
        }
      }
    },
    {
      "name": "Get User by Email",
      "request": {
        "method": "GET",
        "header": [],
        "url": {
          "raw": "http://localhost:8080/api/users/email/john.doe@example.com",
          "protocol": "http",
          "host": ["localhost"],
          "port": "8080",
          "path": ["api", "users", "email", "john.doe@example.com"]
        }
      }
    },
    {
      "name": "Update User",
      "request": {
        "method": "PUT",
        "header": [
          {
            "key": "Content-Type",
            "value": "application/json"
          }
        ],
        "body": {
          "mode": "raw",
          "raw": "{\n  \"name\": \"John Smith\",\n  \"email\": \"john.smith@example.com\"\n}"
        },
        "url": {
          "raw": "http://localhost:8080/api/users/1",
          "protocol": "http",
          "host": ["localhost"],
          "port": "8080",
          "path": ["api", "users", "1"]
        }
      }
    },
    {
      "name": "Delete User",
      "request": {
        "method": "DELETE",
        "header": [],
        "url": {
          "raw": "http://localhost:8080/api/users/1",
          "protocol": "http",
          "host": ["localhost"],
          "port": "8080",
          "path": ["api", "users", "1"]
        }
      }
    }
  ]
}
```

## Sample Test Data
Here are some sample users you can create for testing:

```bash
# User 1
curl -X POST http://localhost:8080/api/users \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Alice Johnson",
    "email": "alice.johnson@example.com"
  }'

# User 2
curl -X POST http://localhost:8080/api/users \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Bob Williams",
    "email": "bob.williams@example.com"
  }'

# User 3
curl -X POST http://localhost:8080/api/users \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Charlie Brown",
    "email": "charlie.brown@example.com"
  }'

# User 4
curl -X POST http://localhost:8080/api/users \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Diana Prince",
    "email": "diana.prince@example.com"
  }'

# User 5
curl -X POST http://localhost:8080/api/users \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Eve Adams",
    "email": "eve.adams@example.com"
  }'
```

## Windows PowerShell Commands
If you're using Windows PowerShell, use these commands instead:

### Create User (PowerShell)
```powershell
Invoke-RestMethod -Uri http://localhost:8080/api/users -Method Post -Headers @{"Content-Type"="application/json"} -Body '{"name":"John Doe","email":"john.doe@example.com"}'
```

### Get All Users (PowerShell)
```powershell
Invoke-RestMethod -Uri http://localhost:8080/api/users -Method Get
```

### Update User (PowerShell)
```powershell
Invoke-RestMethod -Uri http://localhost:8080/api/users/1 -Method Put -Headers @{"Content-Type"="application/json"} -Body '{"name":"John Smith","email":"john.smith@example.com"}'
```

### Delete User (PowerShell)
```powershell
Invoke-RestMethod -Uri http://localhost:8080/api/users/1 -Method Delete
```

## Expected Response Examples

### Successful User Creation
```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john.doe@example.com"
}
```

### Get All Users Response
```json
[
  {
    "id": 1,
    "name": "John Doe",
    "email": "john.doe@example.com"
  },
  {
    "id": 2,
    "name": "Alice Johnson",
    "email": "alice.johnson@example.com"
  }
]
```

### User Not Found Response
```
HTTP 404 Not Found
```

## Troubleshooting

### Common Issues

1. **Connection refused error**
   - Make sure the application is running
   - Check if port 8080 is available

2. **Database connection error**
   - Verify MySQL is running
   - Check database credentials in application.properties
   - Ensure database 'spring_demo' exists

3. **Table doesn't exist error**
   - The application uses `spring.jpa.hibernate.ddl-auto=update` which should create tables automatically
   - If issues persist, manually create the table:

```sql
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255)
);
```

## Project Structure
```
mysql/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/example/mysql/
│   │   │       ├── controller/
│   │   │       │   └── UserController.java
│   │   │       ├── entity/
│   │   │       │   └── User.java
│   │   │       ├── repository/
│   │   │       │   └── Userrepository.java
│   │   │       ├── service/
│   │   │       │   └── UserService.java
│   │   │       └── MysqlApplication.java
│   │   └── resources/
│   │       └── application.properties
│   └── test/
├── pom.xml
└── README.md
```