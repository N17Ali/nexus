# Nexus

A robust, full-stack solution for managing production data, featuring a **C# backend API** and a **high-performance Flutter web admin panel**.  
This project is built on modern architectural principles, designed for scalability, security, and a seamless user experience.

---

## Demo
![Login](assets/Login.gif)
![Theme](assets/Theme.gif)
![Responsive](assets/Responsive.gif)
![Production](assets/Production.gif)
![User](assets/User.gif)

---
## Backend: Nexus API

The backend is a powerful and scalable **RESTful API** built with **C# and .NET 9**.  
It provides secure and efficient data management for the Nexus admin panel and is built with a focus on clean architecture and best practices.

### Key Features
- **Clean Layered Architecture**: Domain, Application, and Infrastructure layers for maintainability and testability.  
- **RESTful API**: Implements secure RESTful APIs with .NET 9 Minimal APIs.  
- **Efficient Data Management**: Entity Framework Core with SQL Server, enforcing unique keys & relationships.  
- **Advanced Patterns**: Repository Pattern & Unit of Work for data access abstraction and transaction management.  
- **Data Auditing & Soft Delete**: Auto-tracked creation & modification timestamps with soft-delete support.  
- **Robust Querying**: Pagination, filtering, and sorting with query parameters.  
- **Docker Integration**: Pre-configured for containerization & consistent deployment.  

### Tech Stack
- **Framework**: C# / .NET 9  
- **Database**: SQL Server  
- **ORM**: Entity Framework Core  
- **Architecture**: Clean Architecture / Domain-Driven Design (DDD)  
- **API Documentation**: OpenAPI / Swagger  
- **Tooling**: Docker, dotnet-ef CLI  

---

## Frontend: Nexus Admin Panel

An elegant, responsive **admin panel built with Flutter** for managing users, sites, and production data.  
It is designed for performance and a clean, modern user experience.

### Key Features
- **Responsive & Adaptive UI**: Optimized for desktop, tablet, and mobile.  
- **Dynamic Theme Switching**: Beautiful dark & light mode with persistent user preferences.  
- **Secure Authentication**: JWT-based with automatic refresh & session handling.  
- **Permission-Based Access**: Role-based UI with feature-level access control.  
- **Data-Rich Dashboard**: Summary cards & interactive charts for metrics.  
- **Advanced Data Tables**: Client-side sorting, searching, filtering, and infinite scrolling.  
- **Modern Data Entry**: Master-detail view on large screens, modal sheets for mobile.  
- **Clean Architecture**: Data, Domain, and Presentation separation for scalability.  

### Tech Stack & Core Packages
- **Framework**: Flutter  
- **Architecture**: Clean Architecture  
- **State Management**: `flutter_bloc` / Cubit  
- **Dependency Injection**: `get_it`  
- **Routing**: `go_router`  
- **Networking**: `Dio`  
- **UI & Theming**: `responsive_builder`, `modal_bottom_sheet`  
- **Storage**: `shared_preferences`  
- **Environment Variables**: `flutter_dotenv`  

---

## Getting Started

Follow these instructions to get the API running locally using **Docker Compose**.

### Prerequisites
- **Docker Desktop** (for containers)  
- **Text Editor** (to create `.env` file)  

---

### Installation & Setup

#### 1. Clone the repository
```bash
git clone github.com/n17ali/nexus
```

#### 2. Set up the Backend
```bash
cd nexus_api
```

Create the environment file:

`.env`
```bash
# SQL Server 'sa' user password
DB_PASSWORD=yourStrong(!)Password

# JWT Authentication settings (generate your own secure keys)
JWTSETTINGS__SECRETKEY=yourSecureJwtKey
JWTSETTINGS__ISSUER=http://nexus.co
JWTSETTINGS__AUDIENCE=http://nexus.co

# Password for the initial seeded admin user
ADMIN_PASSWORD=12345!@qW
```

Build and run the containers:
```bash
docker-compose up --build -d
```
`--build`: Forces a rebuild of the API image

`-d`: Runs the containers in detached mode

#### 3.Set up the Frontend
Navigate to the frontend project:
```bash
cd nexus_client
```
Create the environment file:
```bash
API_BASE_URL=https://localhost:8080/api
```
Install dependencies:
```bash
flutter pub get
```

Create an optimized production build for web:
```bash
flutter build web --wasm
```

___

## License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.