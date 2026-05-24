-- USE master

USE Homework

CREATE TABLE [Employees] 
(
[ID] INT PRIMARY KEY IDENTITY,
[Name] NVARCHAR(50),
[Position] NVARCHAR(50),
[Department] NVARCHAR(50)
);

CREATE TABLE [EmployeeDetails]
(
[ID] INT PRIMARY KEY IDENTITY,
[EmployeeID] INT FOREIGN KEY REFERENCES [Employees]([ID]),
[Email] NVARCHAR(50),
[PhoneNumber] NVARCHAR(15)
);

INSERT INTO Employees ([Name],[Position],[Department]) VALUES
('Micheal','Manager','Marketing'),
('Stacy','Intern','Design'),
('Mike','Senior','IT'),
('Alex','Intern','Manegment'),
('Grum','Senior','Marketing')

SELECT * FROM Employees

INSERT INTO EmployeeDetails ([EmployeeID],[Email],[PhoneNumber]) VALUES
(1,'Michealwork@email.com','001-234-536'),
(2,'Stacywork@email.com','124-624-264'),
(3,'Mikework@email.com','568-264-196'),
(4,'Alexwork@email.com','153-271-845'),
(5,'Grumwork@email.com','174-823-185')

-- # 1
GO
CREATE PROCEDURE sp_addData;1
	@EmployeeName VARCHAR(50),
	@EmployeePosition VARCHAR(50),
	@Department VARCHAR(50)
AS
INSERT INTO Employees ([Name],[Position],[Department]) VALUES (@EmployeeName,@EmployeePosition,@Department)

GO
CREATE PROCEDURE sp_addData;2
	@EmployeeId INT,
	@EmployeeEmail VARCHAR(50),
	@EmployeePhoneNumber VARCHAR(50)
AS
INSERT INTO EmployeeDetails ([EmployeeID],[Email],[PhoneNumber]) VALUES (@EmployeeId,@EmployeeEmail,@EmployeePhoneNumber)
-- # 2
GO
-- DROP PROCEDURE sp_getData
CREATE PROCEDURE sp_getData;1
	@EmployeeId INT,
	@EmployeeName NVARCHAR(50) OUTPUT
AS	
	SELECT @EmployeeName = [Name] FROM Employees WHERE ID = @EmployeeId

GO
CREATE PROCEDURE sp_getData;2
	@EmployeeId INT,
	@EmployeePosition NVARCHAR(50) OUTPUT
AS	
	SELECT @EmployeePosition = Position FROM Employees WHERE ID = @EmployeeId

GO
CREATE PROCEDURE sp_getData;3
	@EmployeeId INT,
	@Department NVARCHAR(50) OUTPUT
AS	
	SELECT @EmployeePhoneNumber = Department FROM Employees WHERE ID = @EmployeeId

GO
CREATE PROCEDURE sp_getData;4
	@EmployeeId INT,
	@EmployeeEmail NVARCHAR(50) OUTPUT
AS	
	SELECT @EmployeePhoneNumber = Email FROM Employees 
	JOIN EmployeeDetails ON EmployeeDetails.EmployeeID = Employees.ID
	WHERE Employees.ID = @EmployeeId

GO
CREATE PROCEDURE sp_getData;5
	@EmployeeId INT,
	@EmployeePhoneNumber NVARCHAR(50) OUTPUT
AS	
	SELECT @EmployeePhoneNumber = [Name] FROM Employees 
	JOIN EmployeeDetails ON EmployeeDetails.EmployeeID = Employees.ID
	WHERE Employees.ID = @EmployeeId

-- # 3
GO
CREATE PROCEDURE sp_updateData;1
	@EmployeeId INT,
	@EmployeeName NVARCHAR(50)
AS	
	UPDATE Employees 
	SET [Name] = @EmployeeName
	WHERE ID = @EmployeeId

GO
CREATE PROCEDURE sp_updateData;2
	@EmployeeId INT,
	@EmployeePosition NVARCHAR(50)
AS	
	UPDATE Employees 
	SET Position = @EmployeePosition
	WHERE ID = @EmployeeId

GO
CREATE PROCEDURE sp_updateData;3
	@EmployeeId INT,
	@Department NVARCHAR(50)
AS	
	UPDATE Employees 
	SET Department = @Department
	WHERE ID = @EmployeeId

GO
CREATE PROCEDURE sp_updateData;4
	@EmployeeId INT,
	@EmployeeEmail NVARCHAR(50)
AS	
	UPDATE EmployeeDetails 
	SET Email = @EmployeeEmail
	WHERE EmployeeID = @EmployeeId

GO
CREATE PROCEDURE sp_updateData;5
	@EmployeeId INT,
	@EmployeePhoneNumber NVARCHAR(50)
AS	
	UPDATE EmployeeDetails
	SET PhoneNumber = @EmployeePhoneNumber
	WHERE EmployeeID = @EmployeeId

-- # 4
GO
CREATE PROCEDURE sp_deleteData;1
	@EmployeeId INT
AS 
	DELETE FROM Employees
	WHERE ID = @EmployeeId

GO
CREATE PROCEDURE sp_deleteData;2
	@EmployeeId INT
AS 
	DELETE FROM EmployeeDetails
	WHERE EmployeeID = @EmployeeId
	DELETE FROM Employees
	WHERE ID = @EmployeeId

-- # 5
GO
CREATE PROCEDURE sp_addDataDefault;1
	@EmployeeName VARCHAR(50) = NULL,
	@EmployeePosition VARCHAR(50) = NULL,
	@Department VARCHAR(50) = NULL
AS
	INSERT INTO Employees ([Name],[Position],[Department]) VALUES (@EmployeeName,@EmployeePosition,@Department)

GO
CREATE PROCEDURE sp_addDataDefault;2
	@EmployeeId INT = NULL,
	@EmployeeEmail VARCHAR(50) = NULL,
	@EmployeePhoneNumber VARCHAR(50) = NULL
AS
	INSERT INTO EmployeeDetails ([EmployeeID],[Email],[PhoneNumber]) VALUES (@EmployeeId,@EmployeeEmail,@EmployeePhoneNumber)

-- # 6
GO
CREATE PROCEDURE sp_getDoubleData;1
	@EmployeeId INT,
	@EmployeeName NVARCHAR(50) OUTPUT,
	@EmployeeEmail NVARCHAR(50) OUTPUT
AS	
	SELECT @EmployeeName = [Name], @EmployeeEmail = Email FROM Employees 
	JOIN EmployeeDetails on EmployeeDetails.EmployeeID = Employees.ID
	WHERE Employees.ID = @EmployeeId

GO
CREATE PROCEDURE sp_getDoubleData;2
	@EmployeeId INT,
	@EmployeePosition NVARCHAR(50) OUTPUT,
	@EmployeePhoneNumber NVARCHAR(50) OUTPUT
AS	
	SELECT @EmployeePosition = Position, @EmployeePhoneNumber = PhoneNumber FROM Employees 
	JOIN EmployeeDetails on EmployeeDetails.EmployeeID = Employees.ID
	WHERE Employees.ID = @EmployeeId