CREATE DATABASE GrievanceDB;
GO

USE GrievanceDB;
GO

-- Users Table
CREATE TABLE Users (
    UserId INT PRIMARY KEY IDENTITY(1,1),
    Username NVARCHAR(50) UNIQUE NOT NULL,
    Password NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    FullName NVARCHAR(100) NOT NULL,
    UserType NVARCHAR(20) NOT NULL, -- 'User', 'Department', 'Admin'
    DepartmentId INT NULL,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE()
);
GO

-- Departments Table
CREATE TABLE Departments (
    DepartmentId INT PRIMARY KEY IDENTITY(1,1),
    DepartmentName NVARCHAR(100) NOT NULL,
    DepartmentType NVARCHAR(50) NOT NULL, -- 'Garbage', 'Pothole', 'StreetLight', etc.
    IsActive BIT DEFAULT 1
);
GO

-- Grievances Table
CREATE TABLE Grievances (
    GrievanceId INT PRIMARY KEY IDENTITY(1,1),
    UserId INT FOREIGN KEY REFERENCES Users(UserId),
    DepartmentId INT FOREIGN KEY REFERENCES Departments(DepartmentId),
    Title NVARCHAR(200) NOT NULL,
    Description NVARCHAR(MAX) NOT NULL,
    Category NVARCHAR(50) NOT NULL,
    Location NVARCHAR(200) NOT NULL,
    Latitude DECIMAL(10, 8),
    Longitude DECIMAL(11, 8),
    ImagePath NVARCHAR(500),
    Status NVARCHAR(20) DEFAULT 'Pending', -- 'Pending', 'Accepted', 'InProgress', 'Completed', 'Rejected'
    CreatedDate DATETIME DEFAULT GETDATE(),
    UpdatedDate DATETIME,
    AssignedTo INT FOREIGN KEY REFERENCES Users(UserId)
);
GO

-- Grievance Updates Table
CREATE TABLE GrievanceUpdates (
    UpdateId INT PRIMARY KEY IDENTITY(1,1),
    GrievanceId INT FOREIGN KEY REFERENCES Grievances(GrievanceId),
    Status NVARCHAR(20) NOT NULL,
    Comments NVARCHAR(MAX),
    UpdatedBy INT FOREIGN KEY REFERENCES Users(UserId),
    UpdatedDate DATETIME DEFAULT GETDATE()
);
GO

-- Insert default departments
INSERT INTO Departments (DepartmentName, DepartmentType) VALUES 
('Municipal Corporation - Garbage', 'Garbage'),
('Public Works Department - Potholes', 'Pothole'),
('Electricity Department - Street Lights', 'StreetLight'),
('Water Supply Department', 'Water'),
('Road Transport Department', 'Road');
GO

-- Insert admin user (password: Admin@123)
INSERT INTO Users (Username, Password, Email, FullName, UserType) VALUES 
('admin', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'admin@grievance.com', 'System Admin', 'Admin');
GO