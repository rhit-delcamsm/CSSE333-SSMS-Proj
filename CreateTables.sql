CREATE TABLE Child (
	ChildID INTEGER NOT NULL IDENTITY(1,1),
	FirstName VARCHAR(50) NOT NULL,
	LastName VARCHAR(50) NULL,
	DateOfBirth DATE NOT NULL,
	[Address] VARCHAR(100) NULL,
	BehaviorScore FLOAT NOT NULL,
	CONSTRAINT PK_Child PRIMARY KEY (ChildID),
	CONSTRAINT UQ_Child UNIQUE (FirstName, LastName, [Address])
)
GO
CREATE TABLE Wishlist (
	WishlistID INT NOT NULL IDENTITY(1,1),
	ChildID INTEGER NOT NULL,
	[Year] INT NOT NULL,
	CONSTRAINT PK_Wishlist PRIMARY KEY (WishlistID),
	CONSTRAINT UQ_Wishlist UNIQUE (ChildID, [Year]),
	CONSTRAINT FK_Wishlist FOREIGN KEY (ChildID) REFERENCES Child (ChildID)
)
GO
CREATE TABLE Toy (
	ToyID INT NOT NULL IDENTITY(1,1),
	ToyName VARCHAR(50) NOT NULL,
	Category VARCHAR(20),
	MinAge INT,
	MaxAge INT,
	CONSTRAINT PK_Gift PRIMARY KEY (ToyID),
	CONSTRAINT UQ_Gift UNIQUE (ToyName)
)
GO
CREATE TABLE WishlistContains (
	WishlistID INT NOT NULL,
	ToyID INT NOT NULL,
	[Priority] FLOAT NULL,
	CONSTRAINT PK_WishlistContains PRIMARY KEY (WishlistID, ToyID),
	CONSTRAINT FK_WishlistContains_Wishlist FOREIGN KEY (WishlistID)
		REFERENCES Wishlist (WishlistID)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	CONSTRAINT FK_WishlistContains_Toy FOREIGN KEY (ToyID)
		REFERENCES Toy (ToyID)
		ON DELETE CASCADE
		ON UPDATE CASCADE
)
GO
CREATE TABLE WorkshopBranch (
	BranchID INT NOT NULL IDENTITY(1,1),
	BranchName VARCHAR(50) NOT NULL,
	[Location] VARCHAR(50) NULL,
	Specialization VARCHAR(50) NULL,
	CertificationRequirements VARCHAR(50) NULL,
	CONSTRAINT PK_WorkshopBranch PRIMARY KEY (BranchID),
	CONSTRAINT UQ_WorkshopBranch UNIQUE (BranchName, [Location])
)
GO
CREATE TABLE ProducedIn (
	ToyID INT NOT NULL,
	BranchID INT NOT NULL,
	StartDate DATE NOT NULL,
	EndDate DATE NULL,
	CONSTRAINT PK_ProducedIn PRIMARY KEY (ToyID, BranchID),
	CONSTRAINT FK_ProducedIn_Toy FOREIGN KEY (ToyID)
		REFERENCES Toy (ToyID),
	CONSTRAINT FK_ProducedIn_Branch FOREIGN KEY (BranchID)
		REFERENCES WorkshopBranch (BranchID)
)
GO
CREATE TABLE Elf (
	ElfID INT NOT NULL IDENTITY(1,1),
	[Name] VARCHAR(20) NOT NULL,
	HireDate DATE NOT NULL,
	CONSTRAINT PK_Elf PRIMARY KEY (ElfID),
	CONSTRAINT UQ_Elf UNIQUE ([Name])
)
GO
CREATE TABLE ElfCertification (
	CertificationID INT NOT NULL IDENTITY(1,1),
	CertificationName VARCHAR(50),
	CONSTRAINT PK_ElfCertification PRIMARY KEY (CertificationID),
	CONSTRAINT UQ_ElfCertification UNIQUE (CertificationName)
)
GO
CREATE TABLE CertifiedFor (
	ElfID INT NOT NULL,
	CertificationID INT NOT NULL,
	CONSTRAINT PK_CertifiedFor PRIMARY KEY (ElfID, CertificationID),
	CONSTRAINT FK_CertifiedFor_Elf FOREIGN KEY (ElfID)
		REFERENCES Elf (ElfID),
	CONSTRAINT FK_CertifiedFor_Cert FOREIGN KEY (CertificationID)
		REFERENCES ElfCertification (CertificationID)
)
GO
CREATE TABLE AssignedTo (
	BranchID INT NOT NULL,
	ElfID INT NOT NULL,
	StartDate DATE NOT NULL,
	EndDate DATE NULL,
	[Role] VARCHAR(20) NULL,
	CONSTRAINT PK_AssignedTo PRIMARY KEY (BranchID, ElfID),
	CONSTRAINT FK_AssignedTo_Branch FOREIGN KEY (BranchID)
		REFERENCES WorkshopBranch (BranchID),
	CONSTRAINT FK_AssignedTo_Elf FOREIGN KEY (ElfID)
		REFERENCES Elf (ElfID)
)
GO
CREATE TABLE Satellite (
	SatelliteID INT NOT NULL IDENTITY(1,1),
	SatelliteName VARCHAR(20) NOT NULL,
	LaunchDate DATE NULL,
	[Status] VARCHAR(50) NULL,
	CONSTRAINT PK_Satellite PRIMARY KEY (SatelliteID),
	CONSTRAINT UQ_Satellite UNIQUE (SatelliteName)
)
GO
CREATE TABLE OperatedBy (
	SatelliteID INT NOT NULL,
	ElfID INT NOT NULL,
	CONSTRAINT PK_OperatedBy PRIMARY KEY (SatelliteID, ElfID),
	CONSTRAINT FK_OperatedBy_Satellite FOREIGN KEY (SatelliteID)
		REFERENCES Satellite (SatelliteID),
	CONSTRAINT FK_OperatedBy_Elf FOREIGN KEY (ElfID)
		REFERENCES Elf (ElfID)
)
GO
CREATE TABLE ObservedBy (
	SatelliteID INT NOT NULL,
	ChildID INT NOT NULL,
	ObservationTime DATETIME NOT NULL,
	BehaviorIncrement FLOAT NOT NULL,
	CONSTRAINT PK_ObservedBy PRIMARY KEY (SatelliteID, ChildID, ObservationTime),
	CONSTRAINT FK_ObservedBy_Satellite FOREIGN KEY (SatelliteID)
		REFERENCES Satellite (SatelliteID),
	CONSTRAINT FK_ObservedBy_Child FOREIGN KEY (ChildID)
		REFERENCES Child (ChildID)
)