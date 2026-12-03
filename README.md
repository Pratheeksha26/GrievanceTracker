# GrievanceTracker

<p align="center">
  <strong>A role-based grievance registration and tracking system built with ASP.NET Web Forms.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/.NET%20Framework-4.7.2-512BD4" alt=".NET Framework 4.7.2">
  <img src="https://img.shields.io/badge/ASP.NET-WebForms-68217A" alt="ASP.NET Web Forms">
  <img src="https://img.shields.io/badge/C%23-6.0-239120" alt="C#">
  <img src="https://img.shields.io/badge/Database-SQL%20Server-CC2927" alt="SQL Server">
  <img src="https://img.shields.io/badge/License-Not%20specified-lightgrey" alt="License">
</p>

## Table of Contents

- [Overview](#overview)
- [Key Features](#key-features)
- [User Roles](#user-roles)
- [Technology Stack](#technology-stack)
- [Architecture](#architecture)
- [Screenshots](#screenshots)
- [Getting Started](#getting-started)
- [Database Setup](#database-setup)
- [Running the Application](#running-the-application)
- [Project Structure](#project-structure)
- [Grievance Workflow](#grievance-workflow)
- [Configuration](#configuration)
- [Security Notes](#security-notes)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)
- [License](#license)

## Overview

**GrievanceTracker** is a web-based complaint and grievance management application developed using **ASP.NET Web Forms, C#, SQL Server, HTML, CSS, JavaScript, and Bootstrap**.

The application provides separate workflows for:

- Citizens/users submitting complaints
- Departments processing and updating grievances
- Administrators managing users, departments, and application-wide records

Each grievance is tracked through a defined lifecycle, allowing users to monitor current status and resolution progress.

## Key Features

### User Features

- Account registration and login
- Submit a grievance with:
  - Title
  - Description
  - Category
  - Location
  - Optional image attachment
- Automatic department assignment based on grievance category
- Personal grievance dashboard
- Filter grievances by search text, category, and status
- View detailed grievance information
- View complaint statistics and status history

### Department Features

- Department-specific grievance dashboard
- View grievances assigned to the department
- Search and filter grievances
- Accept or reject complaints
- Update grievance status
- Track department workload

### Administrator Features

- Platform-wide dashboard
- Manage users
- Activate or deactivate accounts
- Manage departments
- View and monitor grievances
- Maintain category-to-department assignments
- Monitor overall application statistics

## User Roles

| Role | Primary responsibility |
|---|---|
| **User** | Registers complaints and tracks their progress |
| **Department** | Reviews assigned grievances and updates their status |
| **Admin** | Manages users, departments, and system-wide records |

The application establishes role-based dashboard redirection after login:

- `User` → `UserDashboard.aspx`
- `Department` → `DepartmentDashboard.aspx`
- `Admin` → `AdminDashboard.aspx`

## Technology Stack

| Component | Technology |
|---|---|
| Framework | ASP.NET Web Forms, .NET Framework 4.7.2 |
| Language | C# |
| Database | Microsoft SQL Server / SQL Server LocalDB |
| Frontend | HTML, CSS, JavaScript, Bootstrap |
| UI Libraries | jQuery, Bootstrap, ASP.NET Web Optimization |
| IDE | Visual Studio / Visual Studio-compatible tooling |
| Package Management | NuGet, `packages.config` |

### Notable Libraries

The project references packages including:

- Entity Framework 6
- ASP.NET Identity
- Microsoft OWIN
- Newtonsoft.Json
- WebGrease
- Antlr
- ASP.NET Web Optimization
- Microsoft ASP.NET Friendly URLs
- Microsoft.CodeDom.Providers.DotNetCompilerPlatform

## Architecture

The application follows an ASP.NET Web Forms pattern:

- `.aspx` files define the UI
- `.aspx.cs` files contain page event and data-access logic
- `.aspx.designer.cs` files store generated control declarations
- `App_Code/DatabaseHelper.cs` centralizes SQL Server operations
- `App_Code/SecurityHelper.cs` provides session and password hashing helpers
- `App_Start/` contains routing and application configuration
- `Models/IdentityModels.cs` contains identity-related application models
- `Uploads/` stores grievance evidence images

Database operations use parameterized SQL queries through `SqlParameter` objects in `DatabaseHelper`.

## Screenshots

> Add screenshots of the main dashboards and grievance workflow here.

```text
README/images/
├── login.png
├── register.png
├── user-dashboard.png
├── department-dashboard.png
├── admin-dashboard.png
└── create-grievance.png
```

Example placeholders:

### Login

<!-- Add screenshot: ![Login page](README/images/login.png) -->

### User Dashboard

<!-- Add screenshot: ![User dashboard](README/images/user-dashboard.png) -->

### Department Dashboard

<!-- Add screenshot: ![Department dashboard](README/images/department-dashboard.png) -->

### Admin Dashboard

<!-- Add screenshot: ![Admin dashboard](README/images/admin-dashboard.png) -->

## Getting Started

### Prerequisites

Install or configure:

- **Visual Studio 2019 or later**
  - ASP.NET and Web Development workload
  - .NET Framework 4.7.2 targeting pack
- **IIS Express**
- **SQL Server** or **SQL Server LocalDB**
- **SQL Server Management Studio** (optional but recommended)
- NuGet package restore support

### Clone the Repository

```bash
git clone https://github.com/Pratheeksha26/GrievanceTracker.git
cd GrievanceTracker
```

### Open the Project

Open:

```text
GrievanceTracker.slnx
```

Alternatively, open `GrievanceTracker.csproj` in Visual Studio.

Visual Studio should restore the packages listed in `packages.config`.

If NuGet packages are not restored automatically:

```powershell
nuget restore GrievanceTracker.slnx
```

Or use the Visual Studio menu:

```text
Tools > NuGet Package Manager > Restore NuGet Packages
```

## Database Setup

The application reads its connection string from `Web.config`:

```xml
<connectionStrings>
  <add name="GrievanceDB"
       connectionString="Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=GrievanceDB;Integrated Security=True"
       providerName="System.Data.SqlClient" />
</connectionStrings>
```

### LocalDB Setup

1. Create a database named `GrievanceDB`.
2. Create the required tables.
3. Add sample users, departments, and grievances if needed.
4. Start the application using IIS Express.

### Required Tables

Based on the application code, the primary tables are:

- `Users`
- `Departments`
- `Grievances`

### Users Table

Expected columns referenced by the application:

| Column | Purpose |
|---|---|
| `UserId` | Unique user identifier |
| `Username` | Login username |
| `Password` | Stored password hash |
| `Email` | Email address |
| `FullName` | Display name |
| `UserType` | `User`, `Department`, or `Admin` |
| `DepartmentId` | Department mapping for department users |
| `IsActive` | Account activation state |

### Departments Table

Expected columns include:

| Column | Purpose |
|---|---|
| `DepartmentId` | Unique department identifier |
| `DepartmentName` | Department display name |
| `DepartmentType` | Category assigned to the department |
| `IsActive` | Department availability |

### Grievances Table

Expected columns include:

| Column | Purpose |
|---|---|
| `GrievanceId` | Unique grievance identifier |
| `UserId` | Submitted-by user |
| `DepartmentId` | Assigned department |
| `Title` | Grievance title |
| `Description` | Grievance details |
| `Category` | Complaint category |
| `Location` | Complaint location |
| `ImagePath` | Uploaded image path |
| `Status` | Current workflow status |
| `CreatedDate` | Submission date and time |

### Example Status Values

- `Pending`
- `Accepted`
- `InProgress`
- `Completed`
- `Rejected`

## Running the Application

1. Open the solution or project in Visual Studio.
2. Confirm the database connection in `Web.config`.
3. Restore NuGet packages.
4. Set `Default.aspx` or `Login.aspx` as the start page if necessary.
5. Press **F5** or select **Start Debugging**.

The default IIS Express URL is configured as:

```text
https://localhost:44308/
```

This URL can be changed in:

```text
GrievanceTracker.csproj
```

## Project Structure

```text
GrievanceTracker/
├── Account/                 # Account and ASP.NET Identity pages
├── App_Code/                # Database and security helpers
├── App_Start/               # Bundling, routing, identity startup
├── Content/                 # Bootstrap and site CSS
├── Models/                  # Application models
├── Properties/              # Assembly and service dependency metadata
├── Scripts/                 # JavaScript libraries and Web Forms scripts
├── Uploads/                 # Uploaded grievance images
├── AdminDashboard.aspx      # Administrator dashboard
├── DepartmentDashboard.aspx # Department dashboard
├── UserDashboard.aspx       # User dashboard
├── NewGrievance.aspx        # Grievance submission form
├── ViewGrievance.aspx       # Grievance details page
├── Register.aspx            # Application registration page
├── Login.aspx               # Application login page
├── Web.config               # Application and database configuration
├── packages.config          # NuGet package configuration
└── GrievanceTracker.csproj  # Visual Studio project definition
```

## Grievance Workflow

```text
User registration
      |
      v
User login
      |
      v
Submit grievance
      |
      v
Automatic department lookup by category
      |
      v
Status: Pending
      |
      v
Department accepts, rejects, or updates the grievance
      |
      v
Status: Accepted / InProgress / Completed / Rejected
      |
      v
User tracks the grievance from the dashboard
```

## Configuration

### Password Handling

The custom registration and login implementation uses `SecurityHelper.HashPassword`, which currently hashes passwords using SHA-256.

For production use, password hashing should be replaced or supplemented with a password-hashing scheme that supports salts and adaptive work factors, such as PBKDF2 or Argon2.

### File Uploads

New grievance submissions may upload an image. Files are written beneath:

```text
Uploads/
```

A GUID is used to generate the uploaded filename. The application should validate:

- File type
- File size
- Maximum upload size
- Malicious or disguised executable content

### Sensitive Data

- Do not commit real database credentials or private keys.
- Keep local uploads out of version control where possible.
- The repository `.gitignore` already excludes `.env` files, publish profiles, key files, certificates, and database/SQL files.

## Security Notes

The project should undergo the following improvements before production deployment:

- Replace SHA-256-only password storage with a salted password hasher
- Add server-side authorization checks to every role-protected page
- Prevent logging of passwords or sensitive user values
- Restrict allowed image upload formats and maximum file size
- Store uploads outside the web root or validate them against a secure allowlist
- Enable ASP.NET request validation consistently
- Add anti-CSRF protections for state-changing requests
- Audit SQL queries and enforce parameterized database access
- Use HTTPS and secure cookie/session settings
- Move production credentials to secure configuration or environment-specific settings
- Remove debugging output and sensitive exception details

## Troubleshooting

### Cannot connect to SQL Server

Verify:

- SQL Server or SQL Server LocalDB is running
- `(localdb)\MSSQLLocalDB` is available
- The `GrievanceDB` database exists
- `Web.config` contains the correct connection string

### Packages fail to restore

Restore packages through Visual Studio or execute:

```powershell
nuget restore GrievanceTracker.slnx
```

### Login succeeds but the dashboard redirects incorrectly

Verify that the account record contains a valid `UserType`:

- `User`
- `Department`
- `Admin`

Also verify that `IsActive` is set to `1`.

### Uploaded images are missing

Verify:

- The `Uploads` folder exists or can be created
- IIS/IIS Express has write permissions
- Upload file types and sizes pass application validation

### Visual Studio cannot find the project build targets

Open the project in a Visual Studio edition with the **ASP.NET and Web Development** workload and install the .NET Framework 4.7.2 targeting pack.

## Contributing

Contributions are welcome.

1. Fork the repository.
2. Create a feature branch.
3. Make and test your changes.
4. Commit the changes with a clear description.
5. Open a pull request.

Please avoid committing:

- Local database files
- Uploaded images containing personal or test data
- Visual Studio user files
- Certificates or publish profiles
- API keys or credentials

## License

No license has been specified for this repository. Add a license file before making the project available for public reuse or redistribution.

## Repository

- GitHub: https://github.com/Pratheeksha26/GrievanceTracker
- Main project: `GrievanceTracker.csproj`
