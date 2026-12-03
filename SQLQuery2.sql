USE GrievanceDB;
GO

-- Update department users with correct password hash for 'Dept@123'
UPDATE Users 
SET Password = '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92'
WHERE UserType = 'Department';
GO

-- Update admin with correct password hash for 'Admin@123'
UPDATE Users 
SET Password = '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918'
WHERE Username = 'admin';
GO

-- Verify the updates
SELECT UserId, Username, Password, UserType, LEN(Password) as PasswordLength 
FROM Users;
GO