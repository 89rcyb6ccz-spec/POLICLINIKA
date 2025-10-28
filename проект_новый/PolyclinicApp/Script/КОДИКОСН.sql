USE [Polyclinic]
GO
/****** Object:  Database [Polyclinic]    Script Date: 28.10.2025 12:31:41 ******/
CREATE DATABASE [Polyclinic]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'Polyclinic', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\Polyclinic.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'Polyclinic_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\Polyclinic_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [Polyclinic] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [Polyclinic].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [Polyclinic] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [Polyclinic] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [Polyclinic] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [Polyclinic] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [Polyclinic] SET ARITHABORT OFF 
GO
ALTER DATABASE [Polyclinic] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [Polyclinic] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [Polyclinic] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [Polyclinic] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [Polyclinic] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [Polyclinic] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [Polyclinic] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [Polyclinic] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [Polyclinic] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [Polyclinic] SET  DISABLE_BROKER 
GO
ALTER DATABASE [Polyclinic] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [Polyclinic] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [Polyclinic] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [Polyclinic] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [Polyclinic] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [Polyclinic] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [Polyclinic] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [Polyclinic] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [Polyclinic] SET  MULTI_USER 
GO
ALTER DATABASE [Polyclinic] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [Polyclinic] SET DB_CHAINING OFF 
GO
ALTER DATABASE [Polyclinic] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [Polyclinic] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [Polyclinic] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [Polyclinic] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [Polyclinic] SET QUERY_STORE = ON
GO
ALTER DATABASE [Polyclinic] SET QUERY_STORE = ON
(OPERATION_MODE = READ_WRITE, 
 CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), 
 DATA_FLUSH_INTERVAL_SECONDS = 900, 
 INTERVAL_LENGTH_MINUTES = 60, 
 MAX_STORAGE_SIZE_MB = 1000, 
 QUERY_CAPTURE_MODE = AUTO, 
 SIZE_BASED_CLEANUP_MODE = AUTO, 
 MAX_PLANS_PER_QUERY = 200);
GO
USE [Polyclinic]
GO
/****** Object:  Table [dbo].[SocialStatus]    Script Date: 28.10.2025 12:31:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SocialStatus](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PatientStatus]    Script Date: 28.10.2025 12:31:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PatientStatus](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Patient]    Script Date: 28.10.2025 12:31:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Patient](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[LastName] [nvarchar](50) NOT NULL,
	[FirstName] [nvarchar](50) NOT NULL,
	[MiddleName] [nvarchar](50) NULL,
	[BirthDate] [date] NOT NULL,
	[Passport] [nvarchar](20) NULL,
	[Phone] [nvarchar](20) NULL,
	[Address] [nvarchar](200) NULL,
	[IDSocialStatus] [int] NOT NULL,
	[IDPatientStatus] [int] NOT NULL,
	[IDUser] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  View [dbo].[PatientDetails]    Script Date: 28.10.2025 12:31:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- Теперь создаем представления заново
CREATE VIEW [dbo].[PatientDetails] AS
SELECT 
    p.ID,
    p.LastName,
    p.FirstName,
    p.MiddleName,
    p.BirthDate,
    p.Passport,
    p.Phone,
    p.Address,
    ps.Name AS PatientStatus,
    ss.Name AS SocialStatus,
    DATEDIFF(YEAR, p.BirthDate, GETDATE()) AS Age
FROM Patient p
INNER JOIN PatientStatus ps ON p.IDPatientStatus = ps.ID
INNER JOIN SocialStatus ss ON p.IDSocialStatus = ss.ID;
GO
/****** Object:  Table [dbo].[User]    Script Date: 28.10.2025 12:31:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[User](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
	[Login] [nvarchar](50) NOT NULL,
	[Password] [nvarchar](50) NOT NULL,
	[IDRole] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Specialization]    Script Date: 28.10.2025 12:31:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Specialization](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Qualification]    Script Date: 28.10.2025 12:31:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Qualification](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Doctor]    Script Date: 28.10.2025 12:31:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Doctor](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[LastName] [nvarchar](50) NOT NULL,
	[FirstName] [nvarchar](50) NOT NULL,
	[MiddleName] [nvarchar](50) NULL,
	[IDSpecialization] [int] NOT NULL,
	[IDQualification] [int] NOT NULL,
	[IDUser] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  View [dbo].[DoctorDetails]    Script Date: 28.10.2025 12:31:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[DoctorDetails] AS
SELECT 
    d.ID,
    d.LastName,
    d.FirstName,
    d.MiddleName,
    s.Name AS Specialization,
    q.Name AS Qualification,
    u.Login
FROM Doctor d
INNER JOIN Specialization s ON d.IDSpecialization = s.ID
INNER JOIN Qualification q ON d.IDQualification = q.ID
LEFT JOIN [User] u ON d.IDUser = u.ID;
GO
/****** Object:  Table [dbo].[Appointment]    Script Date: 28.10.2025 12:31:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Appointment](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[IDPatient] [int] NOT NULL,
	[IDDoctor] [int] NOT NULL,
	[AppointmentDate] [datetime] NOT NULL,
	[Status] [nvarchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  View [dbo].[AppointmentDetails]    Script Date: 28.10.2025 12:31:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[AppointmentDetails] AS
SELECT 
    a.ID,
    p.LastName + ' ' + p.FirstName AS PatientName,
    d.LastName + ' ' + d.FirstName AS DoctorName,
    s.Name AS Specialization,
    a.AppointmentDate,
    a.Status
FROM Appointment a
INNER JOIN Patient p ON a.IDPatient = p.ID
INNER JOIN Doctor d ON a.IDDoctor = d.ID
INNER JOIN Specialization s ON d.IDSpecialization = s.ID;
GO
/****** Object:  Table [dbo].[Role]    Script Date: 28.10.2025 12:31:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Role](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  View [dbo].[UserRoles]    Script Date: 28.10.2025 12:31:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[UserRoles] AS
SELECT 
    u.ID,
    u.Login,
    u.Password,
    u.Name AS FullName,
    r.Name AS RoleName,
    CASE 
        WHEN r.Name = 'Врач' THEN d.ID
        WHEN r.Name = 'Пациент' THEN p.ID
        ELSE NULL
    END AS RoleSpecificID
FROM [User] u
INNER JOIN [Role] r ON u.IDRole = r.ID
LEFT JOIN Doctor d ON u.ID = d.IDUser
LEFT JOIN Patient p ON u.ID = p.IDUser;
GO
/****** Object:  Table [dbo].[Diagnosis]    Script Date: 28.10.2025 12:31:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Diagnosis](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[IDPatient] [int] NOT NULL,
	[IDDoctor] [int] NOT NULL,
	[DiseaseName] [nvarchar](100) NOT NULL,
	[IsAmbulatoryTreatment] [bit] NOT NULL,
	[DisabilityPeriod] [int] NULL,
	[IsDispensaryObservation] [bit] NOT NULL,
	[TreatmentStartDate] [date] NOT NULL,
	[TreatmentEndDate] [date] NULL,
PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Appointment] ON 

INSERT [dbo].[Appointment] ([ID], [IDPatient], [IDDoctor], [AppointmentDate], [Status]) VALUES (2, 1, 1, CAST(N'2025-10-21T01:25:12.173' AS DateTime), N'Отменен')
INSERT [dbo].[Appointment] ([ID], [IDPatient], [IDDoctor], [AppointmentDate], [Status]) VALUES (3, 1, 1, CAST(N'2025-10-21T01:25:12.173' AS DateTime), N'Отменен')
INSERT [dbo].[Appointment] ([ID], [IDPatient], [IDDoctor], [AppointmentDate], [Status]) VALUES (4, 1, 1, CAST(N'2025-10-21T23:51:02.483' AS DateTime), N'Запланирован')
SET IDENTITY_INSERT [dbo].[Appointment] OFF
GO
SET IDENTITY_INSERT [dbo].[Diagnosis] ON 

INSERT [dbo].[Diagnosis] ([ID], [IDPatient], [IDDoctor], [DiseaseName], [IsAmbulatoryTreatment], [DisabilityPeriod], [IsDispensaryObservation], [TreatmentStartDate], [TreatmentEndDate]) VALUES (1, 1, 1, N'Грипп', 1, 7, 0, CAST(N'2024-01-10' AS Date), NULL)
INSERT [dbo].[Diagnosis] ([ID], [IDPatient], [IDDoctor], [DiseaseName], [IsAmbulatoryTreatment], [DisabilityPeriod], [IsDispensaryObservation], [TreatmentStartDate], [TreatmentEndDate]) VALUES (2, 2, 2, N'Язва желудка', 1, 14, 1, CAST(N'2024-01-05' AS Date), NULL)
INSERT [dbo].[Diagnosis] ([ID], [IDPatient], [IDDoctor], [DiseaseName], [IsAmbulatoryTreatment], [DisabilityPeriod], [IsDispensaryObservation], [TreatmentStartDate], [TreatmentEndDate]) VALUES (3, 3, 1, N'ОРВИ', 1, 5, 0, CAST(N'2024-01-15' AS Date), NULL)
SET IDENTITY_INSERT [dbo].[Diagnosis] OFF
GO
SET IDENTITY_INSERT [dbo].[Doctor] ON 

INSERT [dbo].[Doctor] ([ID], [LastName], [FirstName], [MiddleName], [IDSpecialization], [IDQualification], [IDUser]) VALUES (1, N'Петров', N'Иван', N'Сергеевич', 1, 1, 2)
INSERT [dbo].[Doctor] ([ID], [LastName], [FirstName], [MiddleName], [IDSpecialization], [IDQualification], [IDUser]) VALUES (2, N'Сидорова', N'Наталья', N'Владимировна', 2, 2, NULL)
INSERT [dbo].[Doctor] ([ID], [LastName], [FirstName], [MiddleName], [IDSpecialization], [IDQualification], [IDUser]) VALUES (3, N'Козлов', N'Алексей', N'Михайлович', 3, 1, NULL)
SET IDENTITY_INSERT [dbo].[Doctor] OFF
GO
SET IDENTITY_INSERT [dbo].[Patient] ON 

INSERT [dbo].[Patient] ([ID], [LastName], [FirstName], [MiddleName], [BirthDate], [Passport], [Phone], [Address], [IDSocialStatus], [IDPatientStatus], [IDUser]) VALUES (1, N'Сидоров', N'Сергей', N'Петрович', CAST(N'1980-05-15' AS Date), N'4510 123456', N'+7-900-123-45-67', N'ул. Ленина, д. 10', 2, 1, NULL)
INSERT [dbo].[Patient] ([ID], [LastName], [FirstName], [MiddleName], [BirthDate], [Passport], [Phone], [Address], [IDSocialStatus], [IDPatientStatus], [IDUser]) VALUES (2, N'Смирнова', N'Ольга', N'Ивановна', CAST(N'1975-12-20' AS Date), N'4510 654321', N'+7-900-765-43-21', N'ул. Мира, д. 25', 5, 2, NULL)
INSERT [dbo].[Patient] ([ID], [LastName], [FirstName], [MiddleName], [BirthDate], [Passport], [Phone], [Address], [IDSocialStatus], [IDPatientStatus], [IDUser]) VALUES (3, N'Попов', N'Дмитрий', N'Викторович', CAST(N'1990-08-10' AS Date), N'4510 111111', N'+7-901-111-11-11', N'ул. Советская, д. 5', 1, 1, NULL)
INSERT [dbo].[Patient] ([ID], [LastName], [FirstName], [MiddleName], [BirthDate], [Passport], [Phone], [Address], [IDSocialStatus], [IDPatientStatus], [IDUser]) VALUES (4, N'Василенко', N'Яна', N'Сергеевна', CAST(N'2025-10-20' AS Date), N'6312876957', N'+7-777-777-77-77', N'ул. Домашняя, д. 4', 5, 1, NULL)
SET IDENTITY_INSERT [dbo].[Patient] OFF
GO
SET IDENTITY_INSERT [dbo].[PatientStatus] ON 

INSERT [dbo].[PatientStatus] ([ID], [Name]) VALUES (1, N'Лечится')
INSERT [dbo].[PatientStatus] ([ID], [Name]) VALUES (2, N'Вылечился')
INSERT [dbo].[PatientStatus] ([ID], [Name]) VALUES (3, N'Направлен в стационар')
INSERT [dbo].[PatientStatus] ([ID], [Name]) VALUES (4, N'Умер')
SET IDENTITY_INSERT [dbo].[PatientStatus] OFF
GO
SET IDENTITY_INSERT [dbo].[Qualification] ON 

INSERT [dbo].[Qualification] ([ID], [Name]) VALUES (1, N'1-я категория')
INSERT [dbo].[Qualification] ([ID], [Name]) VALUES (2, N'2-я категория')
INSERT [dbo].[Qualification] ([ID], [Name]) VALUES (3, N'3-я категория')
SET IDENTITY_INSERT [dbo].[Qualification] OFF
GO
SET IDENTITY_INSERT [dbo].[Role] ON 

INSERT [dbo].[Role] ([ID], [Name]) VALUES (1, N'Администратор')
INSERT [dbo].[Role] ([ID], [Name]) VALUES (2, N'Врач')
INSERT [dbo].[Role] ([ID], [Name]) VALUES (3, N'Пациент')
SET IDENTITY_INSERT [dbo].[Role] OFF
GO
SET IDENTITY_INSERT [dbo].[SocialStatus] ON 

INSERT [dbo].[SocialStatus] ([ID], [Name]) VALUES (1, N'Учащийся')
INSERT [dbo].[SocialStatus] ([ID], [Name]) VALUES (2, N'Работающий')
INSERT [dbo].[SocialStatus] ([ID], [Name]) VALUES (3, N'Временно неработающий')
INSERT [dbo].[SocialStatus] ([ID], [Name]) VALUES (4, N'Инвалид')
INSERT [dbo].[SocialStatus] ([ID], [Name]) VALUES (5, N'Пенсионер')
SET IDENTITY_INSERT [dbo].[SocialStatus] OFF
GO
SET IDENTITY_INSERT [dbo].[Specialization] ON 

INSERT [dbo].[Specialization] ([ID], [Name]) VALUES (1, N'Терапевт')
INSERT [dbo].[Specialization] ([ID], [Name]) VALUES (2, N'Невропатолог')
INSERT [dbo].[Specialization] ([ID], [Name]) VALUES (3, N'Хирург')
INSERT [dbo].[Specialization] ([ID], [Name]) VALUES (4, N'Стоматолог')
INSERT [dbo].[Specialization] ([ID], [Name]) VALUES (5, N'Кардиолог')
SET IDENTITY_INSERT [dbo].[Specialization] OFF
GO
SET IDENTITY_INSERT [dbo].[User] ON 

INSERT [dbo].[User] ([ID], [Name], [Login], [Password], [IDRole]) VALUES (1, N'Администратор Степан', N'admin', N'12345', 1)
INSERT [dbo].[User] ([ID], [Name], [Login], [Password], [IDRole]) VALUES (2, N'Врач Наталья', N'doctor', N'12345', 2)
SET IDENTITY_INSERT [dbo].[User] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__User__5E55825BCEE6C79E]    Script Date: 28.10.2025 12:31:41 ******/
ALTER TABLE [dbo].[User] ADD UNIQUE NONCLUSTERED 
(
	[Login] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Appointment] ADD  DEFAULT ('Запланирован') FOR [Status]
GO
ALTER TABLE [dbo].[Diagnosis] ADD  DEFAULT ((0)) FOR [IsAmbulatoryTreatment]
GO
ALTER TABLE [dbo].[Diagnosis] ADD  DEFAULT ((0)) FOR [IsDispensaryObservation]
GO
ALTER TABLE [dbo].[Appointment]  WITH CHECK ADD FOREIGN KEY([IDDoctor])
REFERENCES [dbo].[Doctor] ([ID])
GO
ALTER TABLE [dbo].[Appointment]  WITH CHECK ADD FOREIGN KEY([IDPatient])
REFERENCES [dbo].[Patient] ([ID])
GO
ALTER TABLE [dbo].[Diagnosis]  WITH CHECK ADD FOREIGN KEY([IDDoctor])
REFERENCES [dbo].[Doctor] ([ID])
GO
ALTER TABLE [dbo].[Diagnosis]  WITH CHECK ADD FOREIGN KEY([IDPatient])
REFERENCES [dbo].[Patient] ([ID])
GO
ALTER TABLE [dbo].[Doctor]  WITH CHECK ADD FOREIGN KEY([IDQualification])
REFERENCES [dbo].[Qualification] ([ID])
GO
ALTER TABLE [dbo].[Doctor]  WITH CHECK ADD FOREIGN KEY([IDSpecialization])
REFERENCES [dbo].[Specialization] ([ID])
GO
ALTER TABLE [dbo].[Doctor]  WITH CHECK ADD FOREIGN KEY([IDUser])
REFERENCES [dbo].[User] ([ID])
GO
ALTER TABLE [dbo].[Patient]  WITH CHECK ADD FOREIGN KEY([IDPatientStatus])
REFERENCES [dbo].[PatientStatus] ([ID])
GO
ALTER TABLE [dbo].[Patient]  WITH CHECK ADD FOREIGN KEY([IDSocialStatus])
REFERENCES [dbo].[SocialStatus] ([ID])
GO
ALTER TABLE [dbo].[Patient]  WITH CHECK ADD FOREIGN KEY([IDUser])
REFERENCES [dbo].[User] ([ID])
GO
ALTER TABLE [dbo].[User]  WITH CHECK ADD FOREIGN KEY([IDRole])
REFERENCES [dbo].[Role] ([ID])
GO
USE [master]
GO
ALTER DATABASE [Polyclinic] SET  READ_WRITE 
GO
