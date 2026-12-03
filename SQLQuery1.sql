USE GrievanceDB;
GO

-- First, check existing departments and their IDs
SELECT * FROM Departments;
GO

-- Insert department users (password: Dept@123 for all)
-- Note: DepartmentId values should match your actual department IDs from the previous query
-- Default passwords hashed with SHA256: 'Dept@123' = 8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92

-- Garbage Department User
INSERT INTO Users (Username, Password, Email, FullName, UserType, DepartmentId, IsActive) 
VALUES (
    'garbage_dept', 
    '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', -- Dept@123
    'garbage@dept.gov', 
    'Garbage Department', 
    'Department', 
    1, -- DepartmentId for Garbage (adjust based on your actual ID)
    1
);
GO

-- Pothole Department User
INSERT INTO Users (Username, Password, Email, FullName, UserType, DepartmentId, IsActive) 
VALUES (
    'pothole_dept', 
    '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', -- Dept@123
    'pothole@dept.gov', 
    'Pothole Department', 
    'Department', 
    2, -- DepartmentId for Pothole (adjust based on your actual ID)
    1
);
GO

-- Street Light Department User
INSERT INTO Users (Username, Password, Email, FullName, UserType, DepartmentId, IsActive) 
VALUES (
    'streetlight_dept', 
    '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', -- Dept@123
    'streetlight@dept.gov', 
    'Street Light Department', 
    'Department', 
    3, -- DepartmentId for StreetLight (adjust based on your actual ID)
    1
);
GO

-- Water Department User
INSERT INTO Users (Username, Password, Email, FullName, UserType, DepartmentId, IsActive) 
VALUES (
    'water_dept', 
    '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', -- Dept@123
    'water@dept.gov', 
    'Water Department', 
    'Department', 
    4, -- DepartmentId for Water (adjust based on your actual ID)
    1
);
GO

-- Road Department User
INSERT INTO Users (Username, Password, Email, FullName, UserType, DepartmentId, IsActive) 
VALUES (
    'road_dept', 
    '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', -- Dept@123
    'road@dept.gov', 
    'Road Department', 
    'Department', 
    5, -- DepartmentId for Road (adjust based on your actual ID)
    1
);
GO

-- Verify the users were created
SELECT u.UserId, u.Username, u.FullName, u.UserType, d.DepartmentName, d.DepartmentType
FROM Users u
LEFT JOIN Departments d ON u.DepartmentId = d.DepartmentId
WHERE u.UserType = 'Department';
GO