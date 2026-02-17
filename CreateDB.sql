CREATE DATABASE SantaSatelliteManagementSystem
ON
	PRIMARY (
		NAME='SantaSatelliteManagementSystemData',
		FILENAME='/var/opt/mssql/data/SSMS.mdf',
		SIZE=20MB,
		MAXSIZE=90MB,
		FILEGROWTH=12%
	)
LOG ON
	(
		NAME='SantaSatelliteManagementSystemLog',
		FILENAME='/var/opt/mssql/data/SSMS.ldf',
		SIZE=10MB,
		MAXSIZE=30MB,
		FILEGROWTH=17%
	)