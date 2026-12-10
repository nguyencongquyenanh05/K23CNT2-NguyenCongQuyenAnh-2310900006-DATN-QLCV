-- Full schema and data export. SQL Server Express 2022. Run on an empty target database using SSMS.
-- Includes password hashes; keep with the project submission, do not publish openly.
USE [master]
GO
IF DB_ID(N'NtuDocumentManagement_FDemo_fd4ecfcf') IS NULL EXEC(N'CREATE DATABASE [NtuDocumentManagement_FDemo_fd4ecfcf]')
GO
USE [NtuDocumentManagement_FDemo_fd4ecfcf]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[__EFMigrationsHistory](
	[MigrationId] [nvarchar](150) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[ProductVersion] [nvarchar](32) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
 CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY CLUSTERED 
(
	[MigrationId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ApprovalSteps](
	[Id] [uniqueidentifier] NOT NULL,
	[DocumentId] [uniqueidentifier] NOT NULL,
	[Version] [int] NOT NULL,
	[Order] [int] NOT NULL,
	[ApproverId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Approved] [bit] NOT NULL,
	[ActedUtc] [datetime2](7) NULL,
	[Decision] [nvarchar](30) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Note] [nvarchar](1000) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
 CONSTRAINT [PK_ApprovalSteps] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ArchiveFolders](
	[Id] [uniqueidentifier] NOT NULL,
	[Name] [nvarchar](200) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Year] [int] NOT NULL,
	[DepartmentId] [uniqueidentifier] NOT NULL,
 CONSTRAINT [PK_ArchiveFolders] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ArchiveLinks](
	[Id] [uniqueidentifier] NOT NULL,
	[FolderId] [uniqueidentifier] NOT NULL,
	[DocumentId] [uniqueidentifier] NOT NULL,
 CONSTRAINT [PK_ArchiveLinks] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetRoleClaims](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[RoleId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[ClaimType] [nvarchar](max) COLLATE Latin1_General_100_CI_AI_SC NULL,
	[ClaimValue] [nvarchar](max) COLLATE Latin1_General_100_CI_AI_SC NULL,
 CONSTRAINT [PK_AspNetRoleClaims] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetRoles](
	[Id] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Name] [nvarchar](256) COLLATE Latin1_General_100_CI_AI_SC NULL,
	[NormalizedName] [nvarchar](256) COLLATE Latin1_General_100_CI_AI_SC NULL,
	[ConcurrencyStamp] [nvarchar](max) COLLATE Latin1_General_100_CI_AI_SC NULL,
 CONSTRAINT [PK_AspNetRoles] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserClaims](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[ClaimType] [nvarchar](max) COLLATE Latin1_General_100_CI_AI_SC NULL,
	[ClaimValue] [nvarchar](max) COLLATE Latin1_General_100_CI_AI_SC NULL,
 CONSTRAINT [PK_AspNetUserClaims] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserLogins](
	[LoginProvider] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[ProviderKey] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[ProviderDisplayName] [nvarchar](max) COLLATE Latin1_General_100_CI_AI_SC NULL,
	[UserId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
 CONSTRAINT [PK_AspNetUserLogins] PRIMARY KEY CLUSTERED 
(
	[LoginProvider] ASC,
	[ProviderKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserRoles](
	[UserId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[RoleId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
 CONSTRAINT [PK_AspNetUserRoles] PRIMARY KEY CLUSTERED 
(
	[UserId] ASC,
	[RoleId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUsers](
	[Id] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[FullName] [nvarchar](180) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[DepartmentId] [uniqueidentifier] NOT NULL,
	[SchoolScope] [bit] NOT NULL,
	[Active] [bit] NOT NULL,
	[Position] [nvarchar](120) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[UserName] [nvarchar](256) COLLATE Latin1_General_100_CI_AI_SC NULL,
	[NormalizedUserName] [nvarchar](256) COLLATE Latin1_General_100_CI_AI_SC NULL,
	[Email] [nvarchar](256) COLLATE Latin1_General_100_CI_AI_SC NULL,
	[NormalizedEmail] [nvarchar](256) COLLATE Latin1_General_100_CI_AI_SC NULL,
	[EmailConfirmed] [bit] NOT NULL,
	[PasswordHash] [nvarchar](max) COLLATE Latin1_General_100_CI_AI_SC NULL,
	[SecurityStamp] [nvarchar](max) COLLATE Latin1_General_100_CI_AI_SC NULL,
	[ConcurrencyStamp] [nvarchar](max) COLLATE Latin1_General_100_CI_AI_SC NULL,
	[PhoneNumber] [nvarchar](max) COLLATE Latin1_General_100_CI_AI_SC NULL,
	[PhoneNumberConfirmed] [bit] NOT NULL,
	[TwoFactorEnabled] [bit] NOT NULL,
	[LockoutEnd] [datetimeoffset](7) NULL,
	[LockoutEnabled] [bit] NOT NULL,
	[AccessFailedCount] [int] NOT NULL,
 CONSTRAINT [PK_AspNetUsers] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AspNetUserTokens](
	[UserId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[LoginProvider] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Name] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Value] [nvarchar](max) COLLATE Latin1_General_100_CI_AI_SC NULL,
 CONSTRAINT [PK_AspNetUserTokens] PRIMARY KEY CLUSTERED 
(
	[UserId] ASC,
	[LoginProvider] ASC,
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Attachments](
	[Id] [uniqueidentifier] NOT NULL,
	[DocumentId] [uniqueidentifier] NOT NULL,
	[WorkItemId] [uniqueidentifier] NULL,
	[Version] [int] NOT NULL,
	[OriginalName] [nvarchar](255) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[StorageName] [nvarchar](80) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[ContentType] [nvarchar](120) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Size] [bigint] NOT NULL,
	[Sha256] [nvarchar](64) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[UploaderId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[CreatedUtc] [datetime2](7) NOT NULL,
	[ScanStatus] [nvarchar](50) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
 CONSTRAINT [PK_Attachments] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AuditLogs](
	[Id] [uniqueidentifier] NOT NULL,
	[ActorId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[CreatedUtc] [datetime2](7) NOT NULL,
	[Action] [nvarchar](100) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[EntityType] [nvarchar](100) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[EntityId] [nvarchar](100) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Detail] [nvarchar](2000) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Success] [bit] NOT NULL,
	[CorrelationId] [nvarchar](100) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
 CONSTRAINT [PK_AuditLogs] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CatalogEntries](
	[Id] [uniqueidentifier] NOT NULL,
	[Kind] [nvarchar](40) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Name] [nvarchar](200) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Active] [bit] NOT NULL,
	[Behavior] [int] NULL,
 CONSTRAINT [PK_CatalogEntries] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Counters](
	[Id] [uniqueidentifier] NOT NULL,
	[RegisterId] [uniqueidentifier] NOT NULL,
	[Year] [int] NOT NULL,
	[LastNumber] [int] NOT NULL,
	[RowVersion] [timestamp] NOT NULL,
 CONSTRAINT [PK_Counters] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Departments](
	[Id] [uniqueidentifier] NOT NULL,
	[Name] [nvarchar](180) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[ParentId] [uniqueidentifier] NULL,
	[Active] [bit] NOT NULL,
 CONSTRAINT [PK_Departments] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DocumentComment](
	[Id] [uniqueidentifier] NOT NULL,
	[DocumentId] [uniqueidentifier] NOT NULL,
	[AuthorId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Content] [nvarchar](4000) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[CreatedUtc] [datetime2](7) NOT NULL,
 CONSTRAINT [PK_DocumentComment] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DocumentHistory](
	[Id] [uniqueidentifier] NOT NULL,
	[DocumentId] [uniqueidentifier] NOT NULL,
	[ActorId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Action] [nvarchar](100) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Note] [nvarchar](2000) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[CreatedUtc] [datetime2](7) NOT NULL,
 CONSTRAINT [PK_DocumentHistory] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DocumentRecipient](
	[Id] [uniqueidentifier] NOT NULL,
	[DocumentId] [uniqueidentifier] NOT NULL,
	[Name] [nvarchar](300) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[UserId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NULL,
	[SentUtc] [datetime2](7) NULL,
	[ReceivedUtc] [datetime2](7) NULL,
 CONSTRAINT [PK_DocumentRecipient] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Documents](
	[Id] [uniqueidentifier] NOT NULL,
	[Direction] [int] NOT NULL,
	[Subject] [nvarchar](500) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Content] [nvarchar](max) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Reference] [nvarchar](120) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Organization] [nvarchar](300) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[DepartmentId] [uniqueidentifier] NOT NULL,
	[TypeId] [uniqueidentifier] NOT NULL,
	[RegisterId] [uniqueidentifier] NOT NULL,
	[Number] [int] NULL,
	[RegistrationYear] [int] NULL,
	[OfficialNumber] [nvarchar](120) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[DocumentDate] [date] NOT NULL,
	[Urgency] [int] NOT NULL,
	[Access] [int] NOT NULL,
	[Status] [int] NOT NULL,
	[CreatorId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[CreatedUtc] [datetime2](7) NOT NULL,
	[UpdatedUtc] [datetime2](7) NOT NULL,
	[IssuedUtc] [datetime2](7) NULL,
	[CurrentVersion] [int] NOT NULL,
	[ApprovedVersion] [int] NULL,
	[SearchText] [nvarchar](max) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Tags] [nvarchar](200) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[RowVersion] [timestamp] NOT NULL,
	[StatusBeforeArchive] [int] NULL,
	[AccessEntryId] [uniqueidentifier] NULL,
	[UrgencyEntryId] [uniqueidentifier] NULL,
 CONSTRAINT [PK_Documents] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DocumentVersion](
	[Id] [uniqueidentifier] NOT NULL,
	[DocumentId] [uniqueidentifier] NOT NULL,
	[Number] [int] NOT NULL,
	[Subject] [nvarchar](500) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Content] [nvarchar](max) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[CreatedUtc] [datetime2](7) NOT NULL,
	[AuthorId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
 CONSTRAINT [PK_DocumentVersion] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[IncomingDetails](
	[DocumentId] [uniqueidentifier] NOT NULL,
	[ReceivedDate] [date] NOT NULL,
	[PageCount] [int] NOT NULL,
	[Channel] [nvarchar](100) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[DateExceptionReason] [nvarchar](500) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
 CONSTRAINT [PK_IncomingDetails] PRIMARY KEY CLUSTERED 
(
	[DocumentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Notifications](
	[Id] [uniqueidentifier] NOT NULL,
	[UserId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[DocumentId] [uniqueidentifier] NOT NULL,
	[Message] [nvarchar](200) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[IsRead] [bit] NOT NULL,
	[CreatedUtc] [datetime2](7) NOT NULL,
 CONSTRAINT [PK_Notifications] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OutgoingDetails](
	[DocumentId] [uniqueidentifier] NOT NULL,
	[RelatedIncomingId] [uniqueidentifier] NULL,
	[ExpectedSigner] [nvarchar](180) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Channel] [nvarchar](100) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
 CONSTRAINT [PK_OutgoingDetails] PRIMARY KEY CLUSTERED 
(
	[DocumentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Registers](
	[Id] [uniqueidentifier] NOT NULL,
	[Name] [nvarchar](120) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Direction] [int] NOT NULL,
	[NumberPattern] [nvarchar](80) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Active] [bit] NOT NULL,
 CONSTRAINT [PK_Registers] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Reminders](
	[Id] [uniqueidentifier] NOT NULL,
	[WorkItemId] [uniqueidentifier] NOT NULL,
	[Day] [date] NOT NULL,
	[Kind] [nvarchar](20) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
 CONSTRAINT [PK_Reminders] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Settings](
	[Key] [nvarchar](80) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Value] [nvarchar](1000) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
 CONSTRAINT [PK_Settings] PRIMARY KEY CLUSTERED 
(
	[Key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[WorkItems](
	[Id] [uniqueidentifier] NOT NULL,
	[DocumentId] [uniqueidentifier] NOT NULL,
	[AssigneeId] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[AssignedById] [nvarchar](450) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[Instruction] [nvarchar](1000) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[IsLead] [bit] NOT NULL,
	[Status] [int] NOT NULL,
	[Progress] [int] NOT NULL,
	[AssignedUtc] [datetime2](7) NOT NULL,
	[DueUtc] [datetime2](7) NOT NULL,
	[CompletedUtc] [datetime2](7) NULL,
	[Result] [nvarchar](4000) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[RequestedDueUtc] [datetime2](7) NULL,
	[ExtensionReason] [nvarchar](1000) COLLATE Latin1_General_100_CI_AI_SC NOT NULL,
	[RowVersion] [timestamp] NOT NULL,
	[ParentId] [uniqueidentifier] NULL,
 CONSTRAINT [PK_WorkItems] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
CREATE UNIQUE NONCLUSTERED INDEX [IX_ApprovalSteps_DocumentId_Version_Order] ON [dbo].[ApprovalSteps]
(
	[DocumentId] ASC,
	[Version] ASC,
	[Order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ArchiveFolders_DepartmentId] ON [dbo].[ArchiveFolders]
(
	[DepartmentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_ArchiveLinks_DocumentId] ON [dbo].[ArchiveLinks]
(
	[DocumentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE UNIQUE NONCLUSTERED INDEX [IX_ArchiveLinks_FolderId_DocumentId] ON [dbo].[ArchiveLinks]
(
	[FolderId] ASC,
	[DocumentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_AspNetRoleClaims_RoleId] ON [dbo].[AspNetRoleClaims]
(
	[RoleId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE UNIQUE NONCLUSTERED INDEX [RoleNameIndex] ON [dbo].[AspNetRoles]
(
	[NormalizedName] ASC
)
WHERE ([NormalizedName] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_AspNetUserClaims_UserId] ON [dbo].[AspNetUserClaims]
(
	[UserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_AspNetUserLogins_UserId] ON [dbo].[AspNetUserLogins]
(
	[UserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_AspNetUserRoles_RoleId] ON [dbo].[AspNetUserRoles]
(
	[RoleId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [EmailIndex] ON [dbo].[AspNetUsers]
(
	[NormalizedEmail] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_AspNetUsers_DepartmentId] ON [dbo].[AspNetUsers]
(
	[DepartmentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE UNIQUE NONCLUSTERED INDEX [UserNameIndex] ON [dbo].[AspNetUsers]
(
	[NormalizedUserName] ASC
)
WHERE ([NormalizedUserName] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_Attachments_DocumentId] ON [dbo].[Attachments]
(
	[DocumentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_AuditLogs_CreatedUtc] ON [dbo].[AuditLogs]
(
	[CreatedUtc] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE UNIQUE NONCLUSTERED INDEX [IX_Counters_RegisterId_Year] ON [dbo].[Counters]
(
	[RegisterId] ASC,
	[Year] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_Departments_ParentId] ON [dbo].[Departments]
(
	[ParentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_DocumentComment_DocumentId] ON [dbo].[DocumentComment]
(
	[DocumentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_DocumentHistory_DocumentId] ON [dbo].[DocumentHistory]
(
	[DocumentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_DocumentRecipient_DocumentId] ON [dbo].[DocumentRecipient]
(
	[DocumentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_Documents_AccessEntryId] ON [dbo].[Documents]
(
	[AccessEntryId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_Documents_DepartmentId_Direction_Status_DocumentDate] ON [dbo].[Documents]
(
	[DepartmentId] ASC,
	[Direction] ASC,
	[Status] ASC,
	[DocumentDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_Documents_Reference_Organization_DocumentDate] ON [dbo].[Documents]
(
	[Reference] ASC,
	[Organization] ASC,
	[DocumentDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE UNIQUE NONCLUSTERED INDEX [IX_Documents_RegisterId_RegistrationYear_Number] ON [dbo].[Documents]
(
	[RegisterId] ASC,
	[RegistrationYear] ASC,
	[Number] ASC
)
WHERE ([Number] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_Documents_TypeId] ON [dbo].[Documents]
(
	[TypeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_Documents_UrgencyEntryId] ON [dbo].[Documents]
(
	[UrgencyEntryId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE UNIQUE NONCLUSTERED INDEX [IX_DocumentVersion_DocumentId_Number] ON [dbo].[DocumentVersion]
(
	[DocumentId] ASC,
	[Number] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_Notifications_DocumentId] ON [dbo].[Notifications]
(
	[DocumentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_Notifications_UserId_IsRead_CreatedUtc] ON [dbo].[Notifications]
(
	[UserId] ASC,
	[IsRead] ASC,
	[CreatedUtc] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE UNIQUE NONCLUSTERED INDEX [IX_Reminders_WorkItemId_Day_Kind] ON [dbo].[Reminders]
(
	[WorkItemId] ASC,
	[Day] ASC,
	[Kind] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
CREATE NONCLUSTERED INDEX [IX_WorkItems_AssigneeId_Status_DueUtc] ON [dbo].[WorkItems]
(
	[AssigneeId] ASC,
	[Status] ASC,
	[DueUtc] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_WorkItems_DocumentId] ON [dbo].[WorkItems]
(
	[DocumentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_WorkItems_ParentId] ON [dbo].[WorkItems]
(
	[ParentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
INSERT [dbo].[Departments] ([Id], [Name], [ParentId], [Active]) VALUES (N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'Ban Đào tạo và Khoa học công nghệ', NULL, 1)
GO
INSERT [dbo].[Departments] ([Id], [Name], [ParentId], [Active]) VALUES (N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'Khoa Công nghệ thông tin và Chuyển đổi số', NULL, 1)
GO
INSERT [dbo].[Departments] ([Id], [Name], [ParentId], [Active]) VALUES (N'ef86411d-aa91-48b6-a205-920b4809a1c9', N'Ban Quản trị – Hành chính', NULL, 1)
GO
INSERT [dbo].[Departments] ([Id], [Name], [ParentId], [Active]) VALUES (N'311312e8-4816-490e-83a1-ac64cbcac40e', N'Ban Tài chính – Kế toán', NULL, 1)
GO
INSERT [dbo].[Departments] ([Id], [Name], [ParentId], [Active]) VALUES (N'e45e3866-c467-4fb6-ab30-b7830f31137e', N'Ban Giám hiệu', NULL, 1)
GO
INSERT [dbo].[Departments] ([Id], [Name], [ParentId], [Active]) VALUES (N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'Ban Công tác sinh viên', NULL, 1)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'30000000-0000-0000-0000-000000000001', N'Urgency', N'Bình thường', 1, 0)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'30000000-0000-0000-0000-000000000002', N'Urgency', N'Khẩn', 1, 1)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'30000000-0000-0000-0000-000000000003', N'Urgency', N'Hỏa tốc', 1, 2)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'30000000-0000-0000-0000-000000000004', N'AccessLevel', N'Nội bộ', 1, 0)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'30000000-0000-0000-0000-000000000005', N'AccessLevel', N'Hạn chế', 1, 1)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'6adcfdc4-7af8-4865-a1a9-0226140cc106', N'Organization', N'Cơ quan thử 08c48697', 0, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'a9d71943-c7dc-4e48-9750-0d88a90c1752', N'Organization', N'Đơn vị đối tác (giả lập)', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'1648e599-1f3e-44ef-8a6d-133be0e6366c', N'Tag', N'Nghiên cứu', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'2ef770a7-ffd9-4a32-86a1-3aac21e81ce3', N'Position', N'Giảng viên', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'0b6804c4-9aae-44e1-958e-415cef569280', N'AccessLevel', N'Hạn chế thử 5dd35622', 0, 1)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'c69d2dc2-33aa-4eb2-94f8-5123ff17944d', N'Channel', N'Điện tử', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'e5e35304-69cc-482f-bd85-51ffb5d6be62', N'Tag', N'Hành chính', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'DocumentType', N'Báo cáo', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'a3d97939-f578-4090-b3a9-6a7db4e96a37', N'Organization', N'Cơ quan giáo dục (giả lập)', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'186c71d5-a43a-492a-8afa-81b75c5f88ec', N'Urgency', N'Khẩn thử 5dd35622', 0, 1)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'160f259a-22f7-40b2-b34b-88f0b865906c', N'Tag', N'Nhãn thử 08c48697', 0, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'DocumentType', N'Kế hoạch', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'3f769f70-bf05-4f1c-be04-9043ca637772', N'Urgency', N'Khẩn thử 08c48697', 0, 1)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'eb382191-0ec5-45a6-9dae-90badb42672a', N'Organization', N'Cơ quan thử 5dd35622', 0, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'e0214ffa-0255-4329-8fcc-960cec856c21', N'Tag', N'Nhãn thử 5dd35622', 0, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'229d9e6a-b02a-46b6-97e3-99c1f3e3e1bf', N'Channel', N'Hình thức thử 5dd35622', 0, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'1fdce43b-5fa1-49cb-9e6e-9aec7d349513', N'Position', N'Chức vụ thử 5dd35622', 0, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'9e8f97b8-68ad-47ce-9edc-a17de7f19c54', N'Channel', N'Hình thức thử 08c48697', 0, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'0d5d78a9-9dec-4b13-a540-ac41d1694a91', N'Channel', N'Bưu chính', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'a0b786c3-434d-4837-a315-accf8061cd24', N'Position', N'Chuyên viên', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'24017f21-a256-4875-b578-bf0a2965d1dc', N'Position', N'Trưởng đơn vị', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'a88522f1-aa46-49cc-8355-d0ebb00bbc63', N'Channel', N'Trực tiếp', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'ec1264d8-299c-4c55-98e7-d1d549789112', N'Position', N'Chức vụ thử 08c48697', 0, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'DocumentType', N'Thông báo', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'b1244219-c075-4a54-ac32-dff3d4fc98b8', N'AccessLevel', N'Hạn chế thử 08c48697', 0, 1)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'09d73973-29ca-4192-98eb-e7becf20d426', N'Tag', N'Đào tạo', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'DocumentType', N'Công văn', 1, NULL)
GO
INSERT [dbo].[CatalogEntries] ([Id], [Kind], [Name], [Active], [Behavior]) VALUES (N'777510df-6ec1-4c51-8e87-fd511b572f47', N'DocumentType', N'Quyết định', 1, NULL)
GO
INSERT [dbo].[Registers] ([Id], [Name], [Direction], [NumberPattern], [Active]) VALUES (N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', N'Sổ công văn đi', 1, N'{number}/NTU-HC', 1)
GO
INSERT [dbo].[Registers] ([Id], [Name], [Direction], [NumberPattern], [Active]) VALUES (N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', N'Sổ công văn đến', 0, N'{number}', 1)
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'6c975ea1-89d4-420a-85d8-0385d5ef486a', 1, N'Báo cáo tổng kết hoạt động học kỳ — đợt 54', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'054/DEMO', N'Đơn vị minh họa 4', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'777510df-6ec1-4c51-8e87-fd511b572f47', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', 54, 2026, N'0054/NTU-HC', CAST(N'2026-09-24' AS Date), 2, 0, 12, N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-09-24T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-24T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), 1, 1, N'bao cao tong ket hoat dong hoc ky — dot 54 054/demo 0054/ntu-hc don vi minh hoa 4 demo, nam hoc 54 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'6d50b5f6-9570-4bd7-ada3-0a6f7928237f', 0, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 20', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'020/DEMO', N'Đơn vị minh họa 5', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 20, 2026, N'0020', CAST(N'2026-10-28' AS Date), 1, 0, 5, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-28T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-28T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'trien khai ke hoach nang cao chat luong dao tao — dot 20 020/demo 0020 don vi minh hoa 5 demo, nam hoc 20 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'11aa6a5c-0ecf-43b0-b4ba-0b0156ea9479', 1, N'Kế hoạch tập huấn chuyển đổi số — đợt 46', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'046/DEMO', N'Đơn vị minh họa 1', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-10-02' AS Date), 0, 0, 9, N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-10-02T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-02T10:04:26.2525539' AS DateTime2), NULL, 1, 1, N'ke hoach tap huan chuyen doi so — dot 46 046/demo  don vi minh hoa 1 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'7e5ae459-d2ae-4500-836f-0b9f7de643a3', 0, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 08', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'008/DEMO', N'Đơn vị minh họa 3', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', NULL, NULL, N'', CAST(N'2026-11-09' AS Date), 1, 0, 0, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-09T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-09T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach to chuc tuan sinh hoat cong dan dau khoa — dot 08 008/demo  don vi minh hoa 3 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'685623f0-92c3-4bb9-82d5-107dee29b8df', 0, N'Báo cáo tổng kết hoạt động học kỳ — đợt 33', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'033/DEMO', N'Đơn vị minh họa 3', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 33, 2026, N'0033', CAST(N'2026-10-15' AS Date), 2, 0, 4, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-15T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-15T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'bao cao tong ket hoat dong hoc ky — dot 33 033/demo 0033 don vi minh hoa 3 demo, nam hoc 33 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'da7ae49d-5dcd-4446-bce7-165612182d23', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 55', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'055/DEMO', N'Đơn vị minh họa 5', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-09-23' AS Date), 0, 0, 0, N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-09-23T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-23T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'trien khai ke hoach nang cao chat luong dao tao — dot 55 055/demo  don vi minh hoa 5 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'c7348fdb-01b8-4660-afe7-1bd5a076fd98', 0, N'Kế hoạch tập huấn chuyển đổi số — đợt 11', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'011/DEMO', N'Đơn vị minh họa 1', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 11, 2026, N'0011', CAST(N'2026-11-06' AS Date), 1, 0, 3, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-06T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-06T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach tap huan chuyen doi so — dot 11 011/demo 0011 don vi minh hoa 1 demo, nam hoc 11 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'238a66df-7577-407b-910d-2712d1fd82c1', 1, N'Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. NTU-BROWSER-2026-11-16-f54bb14f', N'', N'', N'Cơ quan thử 5dd35622', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-11-16' AS Date), 1, 1, 0, N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:48:18.0075082' AS DateTime2), CAST(N'2026-11-16T11:48:21.9839981' AS DateTime2), NULL, 3, NULL, N'ra soat ho so va phoi hop xu ly tieng viet co dau. ra soat ho so va phoi hop xu ly tieng viet co dau. ra soat ho so va phoi hop xu ly tieng viet co dau. ra soat ho so va phoi hop xu ly tieng viet co dau. ra soat ho so va phoi hop xu ly tieng viet co dau. ra soat ho so va phoi hop xu ly tieng viet co dau. ra soat ho so va phoi hop xu ly tieng viet co dau. ntu-browser-2026-11-16-f54bb14f   co quan thu 5dd35622 nhan thu 5dd35622  ', N'Nhãn thử 5dd35622', NULL, N'0b6804c4-9aae-44e1-958e-415cef569280', N'186c71d5-a43a-492a-8afa-81b75c5f88ec')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'ce5d06bb-71d3-4020-83aa-2ad6b5689c6d', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 62', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'062/DEMO', N'Đơn vị minh họa 2', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-09-16' AS Date), 1, 0, 6, N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-09-16T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-16T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'trien khai ke hoach nang cao chat luong dao tao — dot 62 062/demo  don vi minh hoa 2 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'c1b8254a-e3ea-4a33-8f12-2b95d906aa41', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 70', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'070/DEMO', N'Đơn vị minh họa 5', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-11-12' AS Date), 0, 0, 9, N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-11-12T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-12T10:04:26.2525539' AS DateTime2), NULL, 1, 1, N'ra soat du lieu phuc vu kiem dinh chat luong — dot 70 070/demo  don vi minh hoa 5 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'c2f434fd-7732-4739-9852-330a2c933d6a', 0, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 16', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'016/DEMO', N'Đơn vị minh họa 1', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 16, 2026, N'0016', CAST(N'2026-11-01' AS Date), 0, 0, 1, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-01T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-01T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'de nghi phoi hop to chuc hoi thao khoa hoc — dot 16 016/demo 0016 don vi minh hoa 1 demo, nam hoc 16 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'8c1b4037-6dbd-47ff-b69d-34b8866feefa', 0, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 30', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'030/DEMO', N'Đơn vị minh họa 5', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 30, 2026, N'0030', CAST(N'2026-10-18' AS Date), 2, 0, 1, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-18T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-18T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'de nghi phoi hop to chuc hoi thao khoa hoc — dot 30 030/demo 0030 don vi minh hoa 5 demo, nam hoc 30 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'1c642f3c-f00c-42ab-b028-3f3822ad5e66', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 48', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'048/DEMO', N'Đơn vị minh họa 3', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', 48, 2026, N'0048/NTU-HC', CAST(N'2026-09-30' AS Date), 2, 0, 12, N'd3ef2596-38fb-4b23-a147-2f21185746f4', CAST(N'2026-09-30T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-30T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), 1, 1, N'trien khai ke hoach nang cao chat luong dao tao — dot 48 048/demo 0048/ntu-hc don vi minh hoa 3 demo, nam hoc 48 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'83b2e262-2644-45cd-8cf8-416ec7da8452', 1, N'Thông báo rà soát cơ sở vật chất — đợt 45', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'045/DEMO', N'Đơn vị minh họa 5', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-10-03' AS Date), 2, 0, 7, N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-10-03T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-03T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'thong bao ra soat co so vat chat — dot 45 045/demo  don vi minh hoa 5 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'8fe5067b-b327-4270-bbb9-443862da894e', 0, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 27', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'027/DEMO', N'Đơn vị minh họa 2', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 27, 2026, N'0027', CAST(N'2026-10-21' AS Date), 2, 1, 5, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-21T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-21T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'trien khai ke hoach nang cao chat luong dao tao — dot 27 027/demo 0027 don vi minh hoa 2 demo, nam hoc 27 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000005', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'c2d0cd67-185b-4f43-b40c-454c31d68475', 0, N'Kế hoạch tập huấn chuyển đổi số — đợt 25', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'025/DEMO', N'Đơn vị minh họa 5', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 25, 2026, N'0025', CAST(N'2026-10-23' AS Date), 0, 0, 3, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-23T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-23T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach tap huan chuyen doi so — dot 25 025/demo 0025 don vi minh hoa 5 demo, nam hoc 25 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'1fa6b1d9-a6a8-495f-a666-464f18592b6f', 0, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 06', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'006/DEMO', N'Đơn vị minh họa 1', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 6, 2026, N'0006', CAST(N'2026-11-11' AS Date), 2, 0, 5, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-11T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-11T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'trien khai ke hoach nang cao chat luong dao tao — dot 06 006/demo 0006 don vi minh hoa 1 demo, nam hoc 6 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'b6e35e81-c6a2-4e62-b3da-47ae9e28df1f', 1, N'Báo cáo tổng kết hoạt động học kỳ — đợt 68', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'068/DEMO', N'Đơn vị minh họa 3', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-11-14' AS Date), 1, 0, 6, N'd3ef2596-38fb-4b23-a147-2f21185746f4', CAST(N'2026-11-14T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-14T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'bao cao tong ket hoat dong hoc ky — dot 68 068/demo  don vi minh hoa 3 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'88886880-ea08-43f4-b9ec-4e0ec3f6f85a', 1, N'Kế hoạch tập huấn chuyển đổi số — đợt 60', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'060/DEMO', N'Đơn vị minh họa 5', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', 60, 2026, N'0060/NTU-HC', CAST(N'2026-09-18' AS Date), 2, 0, 12, N'd3ef2596-38fb-4b23-a147-2f21185746f4', CAST(N'2026-09-18T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-18T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), 1, 1, N'ke hoach tap huan chuyen doi so — dot 60 060/demo 0060/ntu-hc don vi minh hoa 5 demo, nam hoc 60 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'61620f60-2f9f-4018-8645-4e9e6c493279', 1, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 43', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'043/DEMO', N'Đơn vị minh họa 3', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-10-05' AS Date), 0, 0, 0, N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-10-05T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-05T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach to chuc tuan sinh hoat cong dan dau khoa — dot 43 043/demo  don vi minh hoa 3 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'290aa4f6-e435-4144-b68c-509e89a76aa9', 1, N'Báo cáo tổng kết hoạt động học kỳ — đợt 47', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'047/DEMO', N'Đơn vị minh họa 2', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', 47, 2026, N'0047/NTU-HC', CAST(N'2026-10-01' AS Date), 1, 0, 10, N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-10-01T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-01T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), 1, 1, N'bao cao tong ket hoat dong hoc ky — dot 47 047/demo 0047/ntu-hc don vi minh hoa 2 demo, nam hoc 47 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'ef9d8d7b-9045-41d9-b133-5365cab854ab', 1, N'Kế hoạch tập huấn chuyển đổi số — đợt 53', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'053/DEMO', N'Đơn vị minh họa 3', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', 53, 2026, N'0053/NTU-HC', CAST(N'2026-09-25' AS Date), 1, 1, 10, N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-09-25T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-25T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), 1, 1, N'ke hoach tap huan chuyen doi so — dot 53 053/demo 0053/ntu-hc don vi minh hoa 3 demo, nam hoc 53 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000005', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'44efe2b5-67a1-4fe4-9f73-5e24df9b3906', 0, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 13', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'013/DEMO', N'Đơn vị minh họa 3', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 13, 2026, N'0013', CAST(N'2026-11-04' AS Date), 0, 0, 5, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-04T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-04T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'trien khai ke hoach nang cao chat luong dao tao — dot 13 013/demo 0013 don vi minh hoa 3 demo, nam hoc 13 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'84e8bffb-7a38-4f1c-8ac8-64a361353981', 0, N'Báo cáo tổng kết hoạt động học kỳ — đợt 19', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'019/DEMO', N'Đơn vị minh họa 4', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'777510df-6ec1-4c51-8e87-fd511b572f47', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 19, 2026, N'0019', CAST(N'2026-10-29' AS Date), 0, 0, 4, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-29T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-29T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'bao cao tong ket hoat dong hoc ky — dot 19 019/demo 0019 don vi minh hoa 4 demo, nam hoc 19 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'b1e2fd81-354a-41bd-9f8c-674cb73e1b32', 0, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 36', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'036/DEMO', N'Đơn vị minh họa 1', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', NULL, NULL, N'', CAST(N'2026-10-12' AS Date), 2, 0, 0, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-12T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-12T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach to chuc tuan sinh hoat cong dan dau khoa — dot 36 036/demo  don vi minh hoa 1 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'c786a280-ec4d-4557-b7e3-6affa67590ee', 0, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 37', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'037/DEMO', N'Đơn vị minh họa 2', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 37, 2026, N'0037', CAST(N'2026-10-11' AS Date), 0, 0, 1, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-11T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-11T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'de nghi phoi hop to chuc hoi thao khoa hoc — dot 37 037/demo 0037 don vi minh hoa 2 demo, nam hoc 37 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'4fd406bd-f820-4f16-9cc5-6de0693b970b', 0, N'Báo cáo tổng kết hoạt động học kỳ — đợt 12', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'012/DEMO', N'Đơn vị minh họa 2', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 12, 2026, N'0012', CAST(N'2026-11-05' AS Date), 2, 0, 4, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-05T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-05T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'bao cao tong ket hoat dong hoc ky — dot 12 012/demo 0012 don vi minh hoa 2 demo, nam hoc 12 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'dea44cf1-00ce-4584-a1f5-75db895f2e5f', 0, N'Báo cáo tổng kết hoạt động học kỳ — đợt 26', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'026/DEMO', N'Đơn vị minh họa 1', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 26, 2026, N'0026', CAST(N'2026-10-22' AS Date), 1, 0, 4, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-22T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-22T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'bao cao tong ket hoat dong hoc ky — dot 26 026/demo 0026 don vi minh hoa 1 demo, nam hoc 26 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'3406dfe2-4ddf-4706-8b08-78ce9b9ea738', 0, N'Thông báo rà soát cơ sở vật chất — đợt 03', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'003/DEMO', N'Đơn vị minh họa 3', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 3, 2026, N'0003', CAST(N'2026-11-14' AS Date), 2, 0, 2, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-14T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-14T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'thong bao ra soat co so vat chat — dot 03 003/demo 0003 don vi minh hoa 3 demo, nam hoc 3 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'5ee9b41b-3a77-4984-ba4b-7b071839081d', 0, N'Kế hoạch tập huấn chuyển đổi số — đợt 18', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'018/DEMO', N'Đơn vị minh họa 3', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 18, 2026, N'0018', CAST(N'2026-10-30' AS Date), 2, 0, 3, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-30T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-30T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach tap huan chuyen doi so — dot 18 018/demo 0018 don vi minh hoa 3 demo, nam hoc 18 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'71fa4f66-8647-4cf9-ae2c-7c8bee612f36', 0, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 14', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'014/DEMO', N'Đơn vị minh họa 4', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'777510df-6ec1-4c51-8e87-fd511b572f47', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 14, 2026, N'0014', CAST(N'2026-11-03' AS Date), 1, 1, 12, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-03T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-03T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ra soat du lieu phuc vu kiem dinh chat luong — dot 14 014/demo 0014 don vi minh hoa 4 demo, nam hoc 14 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000005', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'dd39d58c-d9d7-490b-835f-7ea5d7f799e2', 1, N'Kế hoạch tập huấn chuyển đổi số — đợt 67', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'067/DEMO', N'Đơn vị minh họa 2', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-11-15' AS Date), 0, 0, 0, N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach tap huan chuyen doi so — dot 67 067/demo  don vi minh hoa 2 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'c3aa3717-c372-4047-bd67-834cbd08768b', 0, N'Báo cáo tổng kết hoạt động học kỳ — đợt 05', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'005/DEMO', N'Đơn vị minh họa 5', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 5, 2026, N'0005', CAST(N'2026-11-12' AS Date), 1, 0, 4, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-12T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-12T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'bao cao tong ket hoat dong hoc ky — dot 05 005/demo 0005 don vi minh hoa 5 demo, nam hoc 5 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'5d172b79-2b76-4ba4-9d9b-84425c04f0da', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 41', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'041/DEMO', N'Đơn vị minh họa 1', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', 41, 2026, N'0041/NTU-HC', CAST(N'2026-10-07' AS Date), 1, 0, 10, N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-10-07T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-07T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), 1, 1, N'trien khai ke hoach nang cao chat luong dao tao — dot 41 041/demo 0041/ntu-hc don vi minh hoa 1 demo, nam hoc 41 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'7c563de3-7df9-4f34-8378-87ef44d36895', 0, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 15', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'015/DEMO', N'Đơn vị minh họa 5', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', NULL, NULL, N'', CAST(N'2026-11-02' AS Date), 2, 0, 0, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-02T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-02T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach to chuc tuan sinh hoat cong dan dau khoa — dot 15 015/demo  don vi minh hoa 5 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'2f64041e-621e-4d4b-a017-88c876c44794', 0, N'Kế hoạch tập huấn chuyển đổi số — đợt 32', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'032/DEMO', N'Đơn vị minh họa 2', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 32, 2026, N'0032', CAST(N'2026-10-16' AS Date), 1, 0, 3, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-16T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-16T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach tap huan chuyen doi so — dot 32 032/demo 0032 don vi minh hoa 2 demo, nam hoc 32 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'86c91a3b-e090-4dd9-b833-8e83f9454489', 0, N'Kế hoạch tập huấn chuyển đổi số — đợt 39', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'039/DEMO', N'Đơn vị minh họa 4', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'777510df-6ec1-4c51-8e87-fd511b572f47', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 39, 2026, N'0039', CAST(N'2026-10-09' AS Date), 2, 0, 3, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-09T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-09T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach tap huan chuyen doi so — dot 39 039/demo 0039 don vi minh hoa 4 demo, nam hoc 39 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'eb8da295-23d8-4575-a59a-93de099cbce2', 0, N'Nghiệm thu giao diện công văn đến · NTU-BROWSER-2026-11-17-c397dfc2', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', N'NTU-BROWSER-2026-11-17-c397dfc2-Incoming', N'Đơn vị kiểm thử giao diện giả lập', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 43, 2026, N'0043', CAST(N'2026-11-17' AS Date), 0, 0, 12, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:22:48.9105074' AS DateTime2), CAST(N'2026-11-17T14:23:41.8751487' AS DateTime2), NULL, 2, NULL, N'nghiem thu giao dien cong van den · ntu-browser-2026-11-17-c397dfc2 ntu-browser-2026-11-17-c397dfc2-incoming 0043 don vi kiem thu giao dien gia lap  43 du lieu gia lap de kiem tra giao dien that, khong phai tai lieu nha truong.', N'', 5, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'a6214459-6807-4e0b-aa1a-943cdad69c8d', 0, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 07', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'007/DEMO', N'Đơn vị minh họa 2', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 7, 2026, N'0007', CAST(N'2026-11-10' AS Date), 0, 0, 12, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-10T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-10T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ra soat du lieu phuc vu kiem dinh chat luong — dot 07 007/demo 0007 don vi minh hoa 2 demo, nam hoc 7 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'72adf1c4-79e8-4072-943e-962f85bd68fc', 0, N'Báo cáo tổng kết hoạt động học kỳ — đợt 40', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'040/DEMO', N'Đơn vị minh họa 5', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 40, 2026, N'0040', CAST(N'2026-10-08' AS Date), 0, 1, 4, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-08T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-08T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'bao cao tong ket hoat dong hoc ky — dot 40 040/demo 0040 don vi minh hoa 5 demo, nam hoc 40 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000005', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'5a9707aa-7530-497e-8880-9f0e140539c1', 0, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 34', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'034/DEMO', N'Đơn vị minh họa 4', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'777510df-6ec1-4c51-8e87-fd511b572f47', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 34, 2026, N'0034', CAST(N'2026-10-14' AS Date), 0, 0, 5, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-14T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-14T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'trien khai ke hoach nang cao chat luong dao tao — dot 34 034/demo 0034 don vi minh hoa 4 demo, nam hoc 34 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'31609982-5c50-4784-9406-9fde542e3500', 1, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 51', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'051/DEMO', N'Đơn vị minh họa 1', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-09-27' AS Date), 2, 0, 7, N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-09-27T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-27T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'de nghi phoi hop to chuc hoi thao khoa hoc — dot 51 051/demo  don vi minh hoa 1 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'50b3f770-e46e-4356-8a2b-a8228d062181', 0, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 01', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'001/DEMO', N'Đơn vị minh họa 1', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', NULL, NULL, N'', CAST(N'2026-11-16' AS Date), 0, 1, 0, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-16T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach to chuc tuan sinh hoat cong dan dau khoa — dot 01 001/demo  don vi minh hoa 1 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000005', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'1067d1b0-885d-4cc3-9416-a98a5be2af20', 0, N'Thông báo rà soát cơ sở vật chất — đợt 17', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'017/DEMO', N'Đơn vị minh họa 2', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 17, 2026, N'0017', CAST(N'2026-10-31' AS Date), 1, 0, 2, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-31T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-31T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'thong bao ra soat co so vat chat — dot 17 017/demo 0017 don vi minh hoa 2 demo, nam hoc 17 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'92d76ff2-f29f-430a-8bd5-aac95b189019', 1, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 58', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'058/DEMO', N'Đơn vị minh họa 3', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-09-20' AS Date), 0, 0, 9, N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-09-20T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-20T10:04:26.2525539' AS DateTime2), NULL, 1, 1, N'de nghi phoi hop to chuc hoi thao khoa hoc — dot 58 058/demo  don vi minh hoa 3 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'd1bcd859-77cd-418f-9a01-acc15c12c251', 0, N'Kế hoạch tập huấn chuyển đổi số — đợt 04', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'004/DEMO', N'Đơn vị minh họa 4', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'777510df-6ec1-4c51-8e87-fd511b572f47', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 4, 2026, N'0004', CAST(N'2026-11-13' AS Date), 0, 0, 3, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-13T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-13T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach tap huan chuyen doi so — dot 04 004/demo 0004 don vi minh hoa 4 demo, nam hoc 4 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'7aba27c5-71ef-4fe7-8a3f-ae76ab361d4e', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 69', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'069/DEMO', N'Đơn vị minh họa 4', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'777510df-6ec1-4c51-8e87-fd511b572f47', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-11-13' AS Date), 2, 0, 7, N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-13T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-13T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'trien khai ke hoach nang cao chat luong dao tao — dot 69 069/demo  don vi minh hoa 4 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'4ee0a6c8-b408-48a4-96bb-afe8015d0df4', 0, N'Thông báo rà soát cơ sở vật chất — đợt 38', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'038/DEMO', N'Đơn vị minh họa 3', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 38, 2026, N'0038', CAST(N'2026-10-10' AS Date), 1, 0, 2, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-10T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-10T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'thong bao ra soat co so vat chat — dot 38 038/demo 0038 don vi minh hoa 3 demo, nam hoc 38 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'19afa379-ef9d-488c-8b11-b185a04193cd', 0, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 21', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'021/DEMO', N'Đơn vị minh họa 1', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 21, 2026, N'0021', CAST(N'2026-10-27' AS Date), 2, 0, 12, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-27T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-27T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ra soat du lieu phuc vu kiem dinh chat luong — dot 21 021/demo 0021 don vi minh hoa 1 demo, nam hoc 21 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'a82324f0-d67c-459f-ab66-b3724ab6884b', 1, N'Thông báo rà soát cơ sở vật chất — đợt 52', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'052/DEMO', N'Đơn vị minh họa 2', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-09-26' AS Date), 0, 0, 9, N'd3ef2596-38fb-4b23-a147-2f21185746f4', CAST(N'2026-09-26T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-26T10:04:26.2525539' AS DateTime2), NULL, 1, 1, N'thong bao ra soat co so vat chat — dot 52 052/demo  don vi minh hoa 2 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'3c9c6261-1059-47ec-afcd-b89f49975e89', 1, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-f54bb14f', N'Nội dung điều chỉnh: approve', N'NTU-BROWSER-2026-11-16-f54bb14f-Outgoing', N'Đơn vị kiểm thử giao diện giả lập', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', 72, 2026, N'0072/NTU-HC', CAST(N'2026-11-16' AS Date), 0, 0, 12, N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:44.8788796' AS DateTime2), CAST(N'2026-11-16T11:48:04.9368837' AS DateTime2), CAST(N'2026-11-16T11:47:59.0098963' AS DateTime2), 7, 7, N'nghiem thu giao dien cong van di · ntu-browser-2026-11-16-f54bb14f ntu-browser-2026-11-16-f54bb14f-outgoing 0072/ntu-hc don vi kiem thu giao dien gia lap  72 noi dung dieu chinh: approve', N'', 11, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'81a77bdb-f751-4257-90e1-b8d8886c363f', 1, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 64', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'064/DEMO', N'Đơn vị minh họa 4', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'777510df-6ec1-4c51-8e87-fd511b572f47', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-09-14' AS Date), 0, 0, 9, N'd3ef2596-38fb-4b23-a147-2f21185746f4', CAST(N'2026-09-14T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-14T10:04:26.2525539' AS DateTime2), NULL, 1, 1, N'ke hoach to chuc tuan sinh hoat cong dan dau khoa — dot 64 064/demo  don vi minh hoa 4 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'5ab78362-d88a-481a-8b86-bb544db21ae0', 1, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 57', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'057/DEMO', N'Đơn vị minh họa 2', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-09-21' AS Date), 2, 0, 7, N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-09-21T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-21T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach to chuc tuan sinh hoat cong dan dau khoa — dot 57 057/demo  don vi minh hoa 2 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'359871b8-64fb-4fc5-95d6-be2fb32a4172', 1, N'Thông báo rà soát cơ sở vật chất — đợt 66', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'066/DEMO', N'Đơn vị minh họa 1', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', 66, 2026, N'0066/NTU-HC', CAST(N'2026-11-16' AS Date), 2, 1, 12, N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-11-16T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-16T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), 1, 1, N'thong bao ra soat co so vat chat — dot 66 066/demo 0066/ntu-hc don vi minh hoa 1 demo, nam hoc 66 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000005', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'5b19116e-25ac-4778-8067-c138f5c8eb0b', 0, N'Thông báo rà soát cơ sở vật chất — đợt 24', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'024/DEMO', N'Đơn vị minh họa 4', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'777510df-6ec1-4c51-8e87-fd511b572f47', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 24, 2026, N'0024', CAST(N'2026-10-24' AS Date), 2, 0, 2, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-24T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-24T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'thong bao ra soat co so vat chat — dot 24 024/demo 0024 don vi minh hoa 4 demo, nam hoc 24 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'e816bc12-d4a3-4872-9ae7-c4d2a7039386', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 42', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'042/DEMO', N'Đơn vị minh họa 2', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', 42, 2026, N'0042/NTU-HC', CAST(N'2026-10-06' AS Date), 2, 0, 12, N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-10-06T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-06T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), 1, 1, N'ra soat du lieu phuc vu kiem dinh chat luong — dot 42 042/demo 0042/ntu-hc don vi minh hoa 2 demo, nam hoc 42 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'4c527edd-5fbf-4fe5-b396-c4ef25af56fb', 0, N'Thông báo rà soát cơ sở vật chất — đợt 31', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'031/DEMO', N'Đơn vị minh họa 1', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 31, 2026, N'0031', CAST(N'2026-10-17' AS Date), 0, 0, 2, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-17T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-17T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'thong bao ra soat co so vat chat — dot 31 031/demo 0031 don vi minh hoa 1 demo, nam hoc 31 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'84360cd2-696a-4ed2-ba64-c518d2e9006b', 1, N'Thông báo rà soát cơ sở vật chất — đợt 59', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'059/DEMO', N'Đơn vị minh họa 4', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'777510df-6ec1-4c51-8e87-fd511b572f47', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', 59, 2026, N'0059/NTU-HC', CAST(N'2026-09-19' AS Date), 1, 0, 10, N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-09-19T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-19T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), 1, 1, N'thong bao ra soat co so vat chat — dot 59 059/demo 0059/ntu-hc don vi minh hoa 4 demo, nam hoc 59 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'2fa8d912-8b99-4e9b-8451-cd0ab744e315', 1, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 65', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'065/DEMO', N'Đơn vị minh họa 5', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', 65, 2026, N'0065/NTU-HC', CAST(N'2026-09-13' AS Date), 1, 0, 10, N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-09-13T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-13T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), 1, 1, N'de nghi phoi hop to chuc hoi thao khoa hoc — dot 65 065/demo 0065/ntu-hc don vi minh hoa 5 demo, nam hoc 65 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'41440d21-c164-497d-9b3c-cd1cc2d5bbc2', 0, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 09', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'009/DEMO', N'Đơn vị minh họa 4', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'777510df-6ec1-4c51-8e87-fd511b572f47', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 9, 2026, N'0009', CAST(N'2026-11-08' AS Date), 2, 0, 1, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-08T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-08T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'de nghi phoi hop to chuc hoi thao khoa hoc — dot 09 009/demo 0009 don vi minh hoa 4 demo, nam hoc 9 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'0147faaa-5318-4985-b272-cdbdadbd7826', 1, N'Báo cáo tổng kết hoạt động học kỳ — đợt 61', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'061/DEMO', N'Đơn vị minh họa 1', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-09-17' AS Date), 0, 0, 0, N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-09-17T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-17T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'bao cao tong ket hoat dong hoc ky — dot 61 061/demo  don vi minh hoa 1 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'e59f5d1a-163e-4b8d-84b6-cf4c6a425632', 1, N'Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. NTU-BROWSER-2026-11-16-c373890f', N'', N'', N'Cơ quan thử 08c48697', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-11-16' AS Date), 1, 1, 0, N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:07:01.8083920' AS DateTime2), CAST(N'2026-11-16T10:07:08.4991360' AS DateTime2), NULL, 3, NULL, N'ra soat ho so va phoi hop xu ly tieng viet co dau. ra soat ho so va phoi hop xu ly tieng viet co dau. ra soat ho so va phoi hop xu ly tieng viet co dau. ra soat ho so va phoi hop xu ly tieng viet co dau. ra soat ho so va phoi hop xu ly tieng viet co dau. ra soat ho so va phoi hop xu ly tieng viet co dau. ra soat ho so va phoi hop xu ly tieng viet co dau. ntu-browser-2026-11-16-c373890f   co quan thu 08c48697 nhan thu 08c48697  ', N'Nhãn thử 08c48697', NULL, N'b1244219-c075-4a54-ac32-dff3d4fc98b8', N'3f769f70-bf05-4f1c-be04-9043ca637772')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'4bfb1c48-e452-4509-8201-d3282c88036a', 0, N'Nghiệm thu giao diện công văn đến · NTU-BROWSER-2026-11-16-f54bb14f', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', N'NTU-BROWSER-2026-11-16-f54bb14f-Incoming', N'Đơn vị kiểm thử giao diện giả lập', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 42, 2026, N'0042', CAST(N'2026-11-16' AS Date), 0, 0, 12, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:47:22.8350302' AS DateTime2), CAST(N'2026-11-16T11:47:37.4384808' AS DateTime2), NULL, 2, NULL, N'nghiem thu giao dien cong van den · ntu-browser-2026-11-16-f54bb14f ntu-browser-2026-11-16-f54bb14f-incoming 0042 don vi kiem thu giao dien gia lap  42 du lieu gia lap de kiem tra giao dien that, khong phai tai lieu nha truong.', N'', 5, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'34369aab-719e-45db-a593-d4329bebbc2f', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 56', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'056/DEMO', N'Đơn vị minh họa 1', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-09-22' AS Date), 1, 0, 6, N'd3ef2596-38fb-4b23-a147-2f21185746f4', CAST(N'2026-09-22T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-22T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ra soat du lieu phuc vu kiem dinh chat luong — dot 56 056/demo  don vi minh hoa 1 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'd210176d-bc4c-40db-8035-d75529bd55d9', 0, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 29', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'029/DEMO', N'Đơn vị minh họa 4', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'777510df-6ec1-4c51-8e87-fd511b572f47', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', NULL, NULL, N'', CAST(N'2026-10-19' AS Date), 1, 0, 0, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-19T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-19T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach to chuc tuan sinh hoat cong dan dau khoa — dot 29 029/demo  don vi minh hoa 4 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'a0f1a0b9-fcc9-4a47-8cc8-d8ff4ad15d5e', 0, N'Thông báo rà soát cơ sở vật chất — đợt 10', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'010/DEMO', N'Đơn vị minh họa 5', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 10, 2026, N'0010', CAST(N'2026-11-07' AS Date), 0, 0, 2, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-07T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-07T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'thong bao ra soat co so vat chat — dot 10 010/demo 0010 don vi minh hoa 5 demo, nam hoc 10 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'e8345d6f-2fa3-45de-8528-dcd31de68686', 1, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 50', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'050/DEMO', N'Đơn vị minh họa 5', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-09-28' AS Date), 1, 0, 6, N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-09-28T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-28T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach to chuc tuan sinh hoat cong dan dau khoa — dot 50 050/demo  don vi minh hoa 5 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'f42fb257-172d-4849-949a-dedb0c7af46c', 0, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 23', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'023/DEMO', N'Đơn vị minh họa 3', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 23, 2026, N'0023', CAST(N'2026-10-25' AS Date), 1, 0, 1, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-25T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-25T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'de nghi phoi hop to chuc hoi thao khoa hoc — dot 23 023/demo 0023 don vi minh hoa 3 demo, nam hoc 23 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', 0, N'Nghiệm thu giao diện công văn đến · NTU-BROWSER-2026-11-16-c373890f', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', N'NTU-BROWSER-2026-11-16-c373890f-Incoming', N'Đơn vị kiểm thử giao diện giả lập', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 41, 2026, N'0041', CAST(N'2026-11-16' AS Date), 0, 0, 12, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:51.2851466' AS DateTime2), CAST(N'2026-11-16T10:05:31.0938426' AS DateTime2), NULL, 2, NULL, N'nghiem thu giao dien cong van den · ntu-browser-2026-11-16-c373890f ntu-browser-2026-11-16-c373890f-incoming 0041 don vi kiem thu giao dien gia lap  41 du lieu gia lap de kiem tra giao dien that, khong phai tai lieu nha truong.', N'', 5, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'e67f04b8-66b1-4e0b-926e-e5182ca70a87', 0, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 35', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'035/DEMO', N'Đơn vị minh họa 5', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'a8550d9d-5a34-4125-83fe-59a6e0382760', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 35, 2026, N'0035', CAST(N'2026-10-13' AS Date), 1, 0, 12, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-13T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-13T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ra soat du lieu phuc vu kiem dinh chat luong — dot 35 035/demo 0035 don vi minh hoa 5 demo, nam hoc 35 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'bbd92715-df3a-41a0-a4a7-e94c2f95d0a4', 0, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 02', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'002/DEMO', N'Đơn vị minh họa 2', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 2, 2026, N'0002', CAST(N'2026-11-15' AS Date), 1, 0, 1, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'de nghi phoi hop to chuc hoi thao khoa hoc — dot 02 002/demo 0002 don vi minh hoa 2 demo, nam hoc 2 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'24a9bca5-ca3f-401c-8828-f3cf9fc5fc4c', 1, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 44', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'044/DEMO', N'Đơn vị minh họa 4', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'777510df-6ec1-4c51-8e87-fd511b572f47', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-10-04' AS Date), 1, 0, 6, N'd3ef2596-38fb-4b23-a147-2f21185746f4', CAST(N'2026-10-04T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-04T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'de nghi phoi hop to chuc hoi thao khoa hoc — dot 44 044/demo  don vi minh hoa 4 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000002')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'26879224-5e4d-4f46-85d8-f54b01129011', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 63', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'063/DEMO', N'Đơn vị minh họa 3', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-09-15' AS Date), 2, 0, 7, N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-09-15T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-15T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ra soat du lieu phuc vu kiem dinh chat luong — dot 63 063/demo  don vi minh hoa 3 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000003')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'6eff97ae-bd8f-4413-ab4b-f5fcc1d3e6d1', 0, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 28', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'028/DEMO', N'Đơn vị minh họa 3', N'311312e8-4816-490e-83a1-ac64cbcac40e', N'e4434ce3-42ad-4c2e-b483-8f7a90cd6c92', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 28, 2026, N'0028', CAST(N'2026-10-20' AS Date), 0, 0, 12, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-20T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-20T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ra soat du lieu phuc vu kiem dinh chat luong — dot 28 028/demo 0028 don vi minh hoa 3 demo, nam hoc 28 du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'89cb0f7f-2f93-4f17-9e88-fb3ead19ee43', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 49', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'049/DEMO', N'Đơn vị minh họa 4', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'777510df-6ec1-4c51-8e87-fd511b572f47', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', NULL, NULL, N'', CAST(N'2026-09-29' AS Date), 0, 0, 0, N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-09-29T10:04:26.2525539' AS DateTime2), CAST(N'2026-09-29T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ra soat du lieu phuc vu kiem dinh chat luong — dot 49 049/demo  don vi minh hoa 4 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 1, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-17-c397dfc2', N'Nội dung điều chỉnh: approve', N'NTU-BROWSER-2026-11-17-c397dfc2-Outgoing', N'Đơn vị kiểm thử giao diện giả lập', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', 73, 2026, N'0073/NTU-HC', CAST(N'2026-11-17' AS Date), 0, 0, 12, N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:03.1615979' AS DateTime2), CAST(N'2026-11-17T14:25:06.3315959' AS DateTime2), CAST(N'2026-11-17T14:24:48.6850780' AS DateTime2), 7, 7, N'nghiem thu giao dien cong van di · ntu-browser-2026-11-17-c397dfc2 ntu-browser-2026-11-17-c397dfc2-outgoing 0073/ntu-hc don vi kiem thu giao dien gia lap  73 noi dung dieu chinh: approve', N'', 11, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'2e2b8495-2982-40c5-8a12-fe023102161e', 1, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-c373890f', N'Nội dung điều chỉnh: approve', N'NTU-BROWSER-2026-11-16-c373890f-Outgoing', N'Đơn vị kiểm thử giao diện giả lập', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', N'e2742def-09d9-4cb4-9f4b-e8fb35ef24ff', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', 71, 2026, N'0071/NTU-HC', CAST(N'2026-11-16' AS Date), 0, 0, 12, N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:43.2376030' AS DateTime2), CAST(N'2026-11-16T10:06:47.2516122' AS DateTime2), CAST(N'2026-11-16T10:06:30.0192635' AS DateTime2), 7, 7, N'nghiem thu giao dien cong van di · ntu-browser-2026-11-16-c373890f ntu-browser-2026-11-16-c373890f-outgoing 0071/ntu-hc don vi kiem thu giao dien gia lap  71 noi dung dieu chinh: approve', N'', 11, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[Documents] ([Id], [Direction], [Subject], [Content], [Reference], [Organization], [DepartmentId], [TypeId], [RegisterId], [Number], [RegistrationYear], [OfficialNumber], [DocumentDate], [Urgency], [Access], [Status], [CreatorId], [CreatedUtc], [UpdatedUtc], [IssuedUtc], [CurrentVersion], [ApprovedVersion], [SearchText], [Tags], [StatusBeforeArchive], [AccessEntryId], [UrgencyEntryId]) VALUES (N'530a479f-4894-4f33-bbb6-febc1a51ad30', 0, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 22', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', N'022/DEMO', N'Đơn vị minh họa 2', N'd539b5e5-42ba-4559-8426-64eb3792dbde', N'bfcbfdc0-4dd1-4c29-a609-d86b55f5c754', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', NULL, NULL, N'', CAST(N'2026-10-26' AS Date), 0, 0, 0, N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-10-26T10:04:26.2525539' AS DateTime2), CAST(N'2026-10-26T10:04:26.2525539' AS DateTime2), NULL, 1, NULL, N'ke hoach to chuc tuan sinh hoat cong dan dau khoa — dot 22 022/demo  don vi minh hoa 2 demo, nam hoc  du lieu hoan toan gia lap phuc vu trinh dien. de nghi don vi ra soat, phoi hop thuc hien va bao cao ket qua theo han duoc giao.', N'demo, năm học', NULL, N'30000000-0000-0000-0000-000000000004', N'30000000-0000-0000-0000-000000000001')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'7f047894-287b-4d90-afb6-03d014296601', N'2e2b8495-2982-40c5-8a12-fe023102161e', 7, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 1, CAST(N'2026-11-16T10:06:26.2198275' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'8d02c025-cc75-4106-a98e-050328e73086', N'11aa6a5c-0ecf-43b0-b4ba-0b0156ea9479', 1, 1, N'122ff69d-2697-4384-880a-4745614db7d9', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'5af44d2a-0545-45ee-9f9b-055011c3d6ce', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 4, 2, N'7627944e-8eca-4825-b3fb-96b7f035a8ac', 0, NULL, N'', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'0fd67cbc-553e-4605-8152-0a770aa281d0', N'2e2b8495-2982-40c5-8a12-fe023102161e', 6, 2, N'7627944e-8eca-4825-b3fb-96b7f035a8ac', 1, CAST(N'2026-11-16T10:06:20.0026924' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'd3e06b87-c8e4-4ae5-943e-0c4c5a510aeb', N'92d76ff2-f29f-430a-8bd5-aac95b189019', 1, 1, N'122ff69d-2697-4384-880a-4745614db7d9', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'be7d8357-735a-4ae4-8d9b-1e3fe2166615', N'a82324f0-d67c-459f-ab66-b3724ab6884b', 1, 1, N'e3ceddcd-23fa-469d-8517-04748683763a', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'f4f9ecca-3a5f-40ca-bae8-1fd9ca9e15f9', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 4, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 0, CAST(N'2026-11-17T14:24:30.0228461' AS DateTime2), N'changes', N'Bổ sung phương án thực hiện')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'f5ba428f-1626-4adb-8c98-2eeb37f51dee', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 7, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 1, CAST(N'2026-11-16T11:47:57.9947478' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'2467e242-580e-4296-8185-36f431c361b6', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 6, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 1, CAST(N'2026-11-17T14:24:37.7728156' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'140d85a0-20c6-40c5-8bf1-3aa19656f4a7', N'84360cd2-696a-4ed2-ba64-c518d2e9006b', 1, 1, N'071e045d-ba56-44b6-a9c1-d1ff224e3e4f', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'e1d25757-8120-40c5-8065-43359af42aeb', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 2, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 0, CAST(N'2026-11-17T14:24:21.2330768' AS DateTime2), N'reject', N'Từ chối bản thử để nghiệm thu nhánh nghiệp vụ')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'697ed3fd-a896-4d36-b296-4582d6398fcc', N'1c642f3c-f00c-42ab-b028-3f3822ad5e66', 1, 1, N'e3ceddcd-23fa-469d-8517-04748683763a', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'9dc5b4f7-d10d-4b09-ba68-4ebfb7c286b8', N'24a9bca5-ca3f-401c-8828-f3cf9fc5fc4c', 1, 1, N'e3ceddcd-23fa-469d-8517-04748683763a', 0, NULL, N'', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'773da577-465e-4944-86a1-54614dcec39e', N'c1b8254a-e3ea-4a33-8f12-2b95d906aa41', 1, 1, N'122ff69d-2697-4384-880a-4745614db7d9', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'6fa126e4-7a20-49bc-a097-5ef06281fee2', N'6c975ea1-89d4-420a-85d8-0385d5ef486a', 1, 1, N'122ff69d-2697-4384-880a-4745614db7d9', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'49515808-3c0b-4b46-b5ce-63701173adbf', N'31609982-5c50-4784-9406-9fde542e3500', 1, 1, N'071e045d-ba56-44b6-a9c1-d1ff224e3e4f', 0, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'changes', N'Bổ sung thông tin tiến độ.')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'5e17b84c-05bc-48ce-a0bf-6690dd47c936', N'83b2e262-2644-45cd-8cf8-416ec7da8452', 1, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 0, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'changes', N'Bổ sung thông tin tiến độ.')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'5087f2ad-9442-4ce1-8911-66ed76fc2f6f', N'81a77bdb-f751-4257-90e1-b8d8886c363f', 1, 1, N'e3ceddcd-23fa-469d-8517-04748683763a', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'981851b8-433f-4d40-9908-686bf60402af', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 6, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 1, CAST(N'2026-11-16T11:47:55.8691713' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'42d80b14-db1a-4173-b08f-68b2b49084d4', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 6, 2, N'7627944e-8eca-4825-b3fb-96b7f035a8ac', 1, CAST(N'2026-11-16T11:47:56.5769838' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'85fb6fe1-ea01-45f1-b4f1-69842f786402', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 2, 2, N'7627944e-8eca-4825-b3fb-96b7f035a8ac', 0, NULL, N'', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'f7f23811-51e4-4404-a2cf-8b38fccea9a6', N'34369aab-719e-45db-a593-d4329bebbc2f', 1, 1, N'e3ceddcd-23fa-469d-8517-04748683763a', 0, NULL, N'', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'40d4087d-4def-4b8c-a0b4-8f0985c40b83', N'7aba27c5-71ef-4fe7-8a3f-ae76ab361d4e', 1, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 0, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'changes', N'Bổ sung thông tin tiến độ.')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'ab4a5047-4c11-4b0c-beb8-976858979511', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 4, 2, N'7627944e-8eca-4825-b3fb-96b7f035a8ac', 0, NULL, N'', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'4ca4266d-ac50-492e-be6c-9e69980ac391', N'ef9d8d7b-9045-41d9-b133-5365cab854ab', 1, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'c781685e-5ef8-4297-8d9b-9f128c5c25cf', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 2, 2, N'7627944e-8eca-4825-b3fb-96b7f035a8ac', 0, NULL, N'', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'6f50dc7d-2733-42c3-85c9-a30adb72f8fb', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 7, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 1, CAST(N'2026-11-17T14:24:45.1456326' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'1c3f6c6d-ab91-4d84-aeb3-a3f217bc08f3', N'2e2b8495-2982-40c5-8a12-fe023102161e', 2, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 0, CAST(N'2026-11-16T10:05:58.7996595' AS DateTime2), N'reject', N'Từ chối bản thử để nghiệm thu nhánh nghiệp vụ')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'1ee08aee-f5d1-42fe-ba45-a559c71e771c', N'ce5d06bb-71d3-4020-83aa-2ad6b5689c6d', 1, 1, N'122ff69d-2697-4384-880a-4745614db7d9', 0, NULL, N'', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'305efec1-51aa-4005-959c-a57fd8ada0de', N'e816bc12-d4a3-4872-9ae7-c4d2a7039386', 1, 1, N'122ff69d-2697-4384-880a-4745614db7d9', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'e6edd49a-542f-4619-84e6-a8599cafd925', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 6, 2, N'7627944e-8eca-4825-b3fb-96b7f035a8ac', 1, CAST(N'2026-11-17T14:24:40.0927110' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'dd55feec-0584-4f10-b1d2-ab5b35b62ecf', N'5d172b79-2b76-4ba4-9d9b-84425c04f0da', 1, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'5df1c0d0-c9f6-4932-9704-b9740f43e1db', N'2e2b8495-2982-40c5-8a12-fe023102161e', 4, 2, N'7627944e-8eca-4825-b3fb-96b7f035a8ac', 0, NULL, N'', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'eb8794bb-4751-4fba-93f2-bb7a94e04cb6', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 4, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 0, CAST(N'2026-11-16T11:47:52.9569478' AS DateTime2), N'changes', N'Bổ sung phương án thực hiện')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'c5aa0e22-a429-4772-8982-c7705d4c67bf', N'26879224-5e4d-4f46-85d8-f54b01129011', 1, 1, N'071e045d-ba56-44b6-a9c1-d1ff224e3e4f', 0, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'changes', N'Bổ sung thông tin tiến độ.')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'eb085c75-8b74-4e68-87fb-d1d98c92ee7f', N'359871b8-64fb-4fc5-95d6-be2fb32a4172', 1, 1, N'122ff69d-2697-4384-880a-4745614db7d9', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'83559863-5606-46be-bb7e-d473d0e95439', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 2, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 0, CAST(N'2026-11-16T11:47:50.3762145' AS DateTime2), N'reject', N'Từ chối bản thử để nghiệm thu nhánh nghiệp vụ')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'ab73beac-01ff-439e-b84d-d4dae8578d40', N'5ab78362-d88a-481a-8b86-bb544db21ae0', 1, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 0, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'changes', N'Bổ sung thông tin tiến độ.')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'ea8c24d4-338a-48d8-9154-d5982411db48', N'290aa4f6-e435-4144-b68c-509e89a76aa9', 1, 1, N'071e045d-ba56-44b6-a9c1-d1ff224e3e4f', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'ec876ee1-59af-407e-bfcb-d7e2b677fe06', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 7, 2, N'7627944e-8eca-4825-b3fb-96b7f035a8ac', 1, CAST(N'2026-11-16T11:47:58.4112394' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'd5d645b7-d63c-4ff6-8ef6-d8d359179736', N'2e2b8495-2982-40c5-8a12-fe023102161e', 2, 2, N'7627944e-8eca-4825-b3fb-96b7f035a8ac', 0, NULL, N'', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'c272168e-95ea-4255-8cb9-d91c163ac68a', N'2e2b8495-2982-40c5-8a12-fe023102161e', 4, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 0, CAST(N'2026-11-16T10:06:08.3050094' AS DateTime2), N'changes', N'Bổ sung phương án thực hiện')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'68b7e0eb-9c44-404a-b33a-dd4fab7d94f3', N'2e2b8495-2982-40c5-8a12-fe023102161e', 6, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 1, CAST(N'2026-11-16T10:06:17.7554899' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'a5081879-2e79-45f7-aa74-df702c90ad90', N'e8345d6f-2fa3-45de-8528-dcd31de68686', 1, 1, N'122ff69d-2697-4384-880a-4745614db7d9', 0, NULL, N'', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'8e585b21-cd20-43c3-9a3d-df94a8a7f227', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 7, 2, N'7627944e-8eca-4825-b3fb-96b7f035a8ac', 1, CAST(N'2026-11-17T14:24:47.3877852' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'85b8b8f8-9604-4aae-a3e7-ea0c7122953f', N'2fa8d912-8b99-4e9b-8451-cd0ab744e315', 1, 1, N'c0150f53-3364-4940-8244-f8d71f16385a', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'c4ab1b96-b071-4ccc-a07f-eb250defb8e9', N'b6e35e81-c6a2-4e62-b3da-47ae9e28df1f', 1, 1, N'e3ceddcd-23fa-469d-8517-04748683763a', 0, NULL, N'', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'49ab27aa-3b30-49d3-bb17-f23753a8542d', N'88886880-ea08-43f4-b9ec-4e0ec3f6f85a', 1, 1, N'e3ceddcd-23fa-469d-8517-04748683763a', 1, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ApprovalSteps] ([Id], [DocumentId], [Version], [Order], [ApproverId], [Approved], [ActedUtc], [Decision], [Note]) VALUES (N'b9bc084a-1555-4008-9cff-f78c47249598', N'2e2b8495-2982-40c5-8a12-fe023102161e', 7, 2, N'7627944e-8eca-4825-b3fb-96b7f035a8ac', 1, CAST(N'2026-11-16T10:06:28.3738376' AS DateTime2), N'approve', N'')
GO
INSERT [dbo].[ArchiveFolders] ([Id], [Name], [Year], [DepartmentId]) VALUES (N'9a85d685-95dd-491f-8496-18a3b9fc41fc', N'Hồ sơ công tác 2026', 2026, N'ef86411d-aa91-48b6-a205-920b4809a1c9')
GO
INSERT [dbo].[ArchiveFolders] ([Id], [Name], [Year], [DepartmentId]) VALUES (N'e370020f-2a9e-4f69-b234-8b759349c538', N'Hồ sơ công tác 2026', 2026, N'311312e8-4816-490e-83a1-ac64cbcac40e')
GO
INSERT [dbo].[ArchiveFolders] ([Id], [Name], [Year], [DepartmentId]) VALUES (N'382fb998-295c-4467-bfb6-9c84c9bc6936', N'Hồ sơ công tác 2026', 2026, N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989')
GO
INSERT [dbo].[ArchiveFolders] ([Id], [Name], [Year], [DepartmentId]) VALUES (N'79a04b55-2a70-4d22-a105-becbcc985fe8', N'Hồ sơ công tác 2026', 2026, N'd539b5e5-42ba-4559-8426-64eb3792dbde')
GO
INSERT [dbo].[ArchiveFolders] ([Id], [Name], [Year], [DepartmentId]) VALUES (N'ae9acc38-8806-4ef3-8035-d7aadb9f62e4', N'Hồ sơ công tác 2026', 2026, N'e45e3866-c467-4fb6-ab30-b7830f31137e')
GO
INSERT [dbo].[ArchiveFolders] ([Id], [Name], [Year], [DepartmentId]) VALUES (N'df19ca85-9877-490a-9588-e125631f8bae', N'Hồ sơ công tác 2026', 2026, N'cf5429f6-52ce-4030-bda0-c3fc009e3acf')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'd1d958b9-0f4e-469e-8dc9-99460c40a68d', N'e370020f-2a9e-4f69-b234-8b759349c538', N'1c642f3c-f00c-42ab-b028-3f3822ad5e66')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'60d664ca-7134-4923-a5c7-426b7d90d509', N'e370020f-2a9e-4f69-b234-8b759349c538', N'88886880-ea08-43f4-b9ec-4e0ec3f6f85a')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'97c549d1-7860-4536-a00f-a8afeaa97674', N'e370020f-2a9e-4f69-b234-8b759349c538', N'6eff97ae-bd8f-4413-ab4b-f5fcc1d3e6d1')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'e5c4d5c9-a665-403e-a9bb-7293f8aed294', N'382fb998-295c-4467-bfb6-9c84c9bc6936', N'eb8da295-23d8-4575-a59a-93de099cbce2')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'2dec6688-585b-4ee2-8c27-2cc5473008f2', N'382fb998-295c-4467-bfb6-9c84c9bc6936', N'19afa379-ef9d-488c-8b11-b185a04193cd')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'7a4facdd-0367-44d2-9f15-a30862d0e564', N'382fb998-295c-4467-bfb6-9c84c9bc6936', N'3c9c6261-1059-47ec-afcd-b89f49975e89')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'01532297-2889-4d83-9783-01f9cdba0fd4', N'382fb998-295c-4467-bfb6-9c84c9bc6936', N'4bfb1c48-e452-4509-8201-d3282c88036a')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'37c799c6-fb42-4282-a72d-1ffe59b9345b', N'382fb998-295c-4467-bfb6-9c84c9bc6936', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'4627c6cf-8a61-45d1-99a5-92eeeff00f24', N'382fb998-295c-4467-bfb6-9c84c9bc6936', N'38f68ab2-3f3d-4355-bb73-fbae3d781731')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'befd7561-32b7-40a8-b755-f5b2e24609ea', N'382fb998-295c-4467-bfb6-9c84c9bc6936', N'2e2b8495-2982-40c5-8a12-fe023102161e')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'd51e7237-9fe2-46b1-9841-dfc64a1ac411', N'79a04b55-2a70-4d22-a105-becbcc985fe8', N'6c975ea1-89d4-420a-85d8-0385d5ef486a')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'0f74e2eb-cd7c-48be-96b7-4a27dc8456af', N'79a04b55-2a70-4d22-a105-becbcc985fe8', N'71fa4f66-8647-4cf9-ae2c-7c8bee612f36')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'438218b7-de17-4004-87a8-f7580bd6a466', N'79a04b55-2a70-4d22-a105-becbcc985fe8', N'359871b8-64fb-4fc5-95d6-be2fb32a4172')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'2e2a5d99-01ae-4718-b329-b70abf1f7d43', N'79a04b55-2a70-4d22-a105-becbcc985fe8', N'e816bc12-d4a3-4872-9ae7-c4d2a7039386')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'1a9adad5-2678-4dd6-b871-78b66ec761cd', N'df19ca85-9877-490a-9588-e125631f8bae', N'a6214459-6807-4e0b-aa1a-943cdad69c8d')
GO
INSERT [dbo].[ArchiveLinks] ([Id], [FolderId], [DocumentId]) VALUES (N'79285d3b-0efe-4df7-a283-621184cb1804', N'df19ca85-9877-490a-9588-e125631f8bae', N'e67f04b8-66b1-4e0b-926e-e5182ca70a87')
GO
INSERT [dbo].[AspNetRoles] ([Id], [Name], [NormalizedName], [ConcurrencyStamp]) VALUES (N'1ce89528-0904-4875-9610-82f5cd5cca25', N'ClericalStaff', N'CLERICALSTAFF', N'1292bbf1-3c4b-46b8-8435-2529781ebee4')
GO
INSERT [dbo].[AspNetRoles] ([Id], [Name], [NormalizedName], [ConcurrencyStamp]) VALUES (N'76a840cc-5f8e-42f9-80c4-71858ae629db', N'DepartmentLeader', N'DEPARTMENTLEADER', N'8f4e6dea-85b7-44b9-a851-ed59b2a7b7d5')
GO
INSERT [dbo].[AspNetRoles] ([Id], [Name], [NormalizedName], [ConcurrencyStamp]) VALUES (N'7cebd6e9-93c7-4d07-963a-42d02c8c788d', N'Staff', N'STAFF', N'da029022-d168-4fc3-90ab-61bf2d94cac5')
GO
INSERT [dbo].[AspNetRoles] ([Id], [Name], [NormalizedName], [ConcurrencyStamp]) VALUES (N'90d35087-d05d-4878-8af8-a6deaa25cdce', N'SystemAdmin', N'SYSTEMADMIN', N'f6272260-fac6-4b3f-a538-c9544b721e73')
GO
INSERT [dbo].[AspNetRoles] ([Id], [Name], [NormalizedName], [ConcurrencyStamp]) VALUES (N'b42e9a3f-b174-4fce-861b-4866715d1122', N'SchoolLeader', N'SCHOOLLEADER', N'a928d0ec-ac0e-4319-9c66-a0a2561938f5')
GO
INSERT [dbo].[AspNetRoles] ([Id], [Name], [NormalizedName], [ConcurrencyStamp]) VALUES (N'e7b97552-5cbe-44f3-be6f-7640eaf52836', N'ReadOnly', N'READONLY', N'739f1fd2-a4b1-4469-9d10-da1a6184f7ca')
GO
SET IDENTITY_INSERT [dbo].[AspNetRoleClaims] ON 

GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (1, N'90d35087-d05d-4878-8af8-a6deaa25cdce', N'permission', N'Users.Manage')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (2, N'90d35087-d05d-4878-8af8-a6deaa25cdce', N'permission', N'Categories.Manage')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (3, N'90d35087-d05d-4878-8af8-a6deaa25cdce', N'permission', N'Audit.View')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (4, N'90d35087-d05d-4878-8af8-a6deaa25cdce', N'permission', N'Settings.Manage')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (5, N'1ce89528-0904-4875-9610-82f5cd5cca25', N'permission', N'Incoming.View')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (6, N'1ce89528-0904-4875-9610-82f5cd5cca25', N'permission', N'Incoming.Create')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (7, N'1ce89528-0904-4875-9610-82f5cd5cca25', N'permission', N'Incoming.Edit')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (8, N'1ce89528-0904-4875-9610-82f5cd5cca25', N'permission', N'Incoming.Register')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (9, N'1ce89528-0904-4875-9610-82f5cd5cca25', N'permission', N'Outgoing.View')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (10, N'1ce89528-0904-4875-9610-82f5cd5cca25', N'permission', N'Outgoing.Issue')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (11, N'1ce89528-0904-4875-9610-82f5cd5cca25', N'permission', N'Documents.Download')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (12, N'1ce89528-0904-4875-9610-82f5cd5cca25', N'permission', N'Documents.Archive')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (13, N'1ce89528-0904-4875-9610-82f5cd5cca25', N'permission', N'Reports.View')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (14, N'1ce89528-0904-4875-9610-82f5cd5cca25', N'permission', N'Reports.Export')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (15, N'b42e9a3f-b174-4fce-861b-4866715d1122', N'permission', N'Incoming.View')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (16, N'b42e9a3f-b174-4fce-861b-4866715d1122', N'permission', N'Incoming.Assign')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (17, N'b42e9a3f-b174-4fce-861b-4866715d1122', N'permission', N'Outgoing.View')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (18, N'b42e9a3f-b174-4fce-861b-4866715d1122', N'permission', N'Outgoing.Create')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (19, N'b42e9a3f-b174-4fce-861b-4866715d1122', N'permission', N'Outgoing.Edit')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (20, N'b42e9a3f-b174-4fce-861b-4866715d1122', N'permission', N'Outgoing.Submit')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (21, N'b42e9a3f-b174-4fce-861b-4866715d1122', N'permission', N'Outgoing.Approve')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (22, N'b42e9a3f-b174-4fce-861b-4866715d1122', N'permission', N'Documents.Download')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (23, N'b42e9a3f-b174-4fce-861b-4866715d1122', N'permission', N'Documents.ViewRestricted')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (24, N'b42e9a3f-b174-4fce-861b-4866715d1122', N'permission', N'Documents.Archive')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (25, N'b42e9a3f-b174-4fce-861b-4866715d1122', N'permission', N'Documents.Reopen')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (26, N'b42e9a3f-b174-4fce-861b-4866715d1122', N'permission', N'Reports.View')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (27, N'b42e9a3f-b174-4fce-861b-4866715d1122', N'permission', N'Reports.Export')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (28, N'b42e9a3f-b174-4fce-861b-4866715d1122', N'permission', N'Work.Process')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (29, N'76a840cc-5f8e-42f9-80c4-71858ae629db', N'permission', N'Incoming.View')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (30, N'76a840cc-5f8e-42f9-80c4-71858ae629db', N'permission', N'Incoming.Assign')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (31, N'76a840cc-5f8e-42f9-80c4-71858ae629db', N'permission', N'Outgoing.View')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (32, N'76a840cc-5f8e-42f9-80c4-71858ae629db', N'permission', N'Outgoing.Create')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (33, N'76a840cc-5f8e-42f9-80c4-71858ae629db', N'permission', N'Outgoing.Edit')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (34, N'76a840cc-5f8e-42f9-80c4-71858ae629db', N'permission', N'Outgoing.Submit')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (35, N'76a840cc-5f8e-42f9-80c4-71858ae629db', N'permission', N'Outgoing.Approve')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (36, N'76a840cc-5f8e-42f9-80c4-71858ae629db', N'permission', N'Documents.Download')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (37, N'76a840cc-5f8e-42f9-80c4-71858ae629db', N'permission', N'Documents.ViewRestricted')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (38, N'76a840cc-5f8e-42f9-80c4-71858ae629db', N'permission', N'Documents.Archive')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (39, N'76a840cc-5f8e-42f9-80c4-71858ae629db', N'permission', N'Reports.View')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (40, N'76a840cc-5f8e-42f9-80c4-71858ae629db', N'permission', N'Reports.Export')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (41, N'76a840cc-5f8e-42f9-80c4-71858ae629db', N'permission', N'Work.Process')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (42, N'7cebd6e9-93c7-4d07-963a-42d02c8c788d', N'permission', N'Incoming.View')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (43, N'7cebd6e9-93c7-4d07-963a-42d02c8c788d', N'permission', N'Outgoing.View')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (44, N'7cebd6e9-93c7-4d07-963a-42d02c8c788d', N'permission', N'Outgoing.Create')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (45, N'7cebd6e9-93c7-4d07-963a-42d02c8c788d', N'permission', N'Outgoing.Edit')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (46, N'7cebd6e9-93c7-4d07-963a-42d02c8c788d', N'permission', N'Outgoing.Submit')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (47, N'7cebd6e9-93c7-4d07-963a-42d02c8c788d', N'permission', N'Documents.Download')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (48, N'7cebd6e9-93c7-4d07-963a-42d02c8c788d', N'permission', N'Work.Process')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (49, N'e7b97552-5cbe-44f3-be6f-7640eaf52836', N'permission', N'Incoming.View')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (50, N'e7b97552-5cbe-44f3-be6f-7640eaf52836', N'permission', N'Outgoing.View')
GO
INSERT [dbo].[AspNetRoleClaims] ([Id], [RoleId], [ClaimType], [ClaimValue]) VALUES (51, N'e7b97552-5cbe-44f3-be6f-7640eaf52836', N'permission', N'Documents.Download')
GO
SET IDENTITY_INSERT [dbo].[AspNetRoleClaims] OFF
GO
INSERT [dbo].[AspNetUsers] ([Id], [FullName], [DepartmentId], [SchoolScope], [Active], [Position], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'071e045d-ba56-44b6-a9c1-d1ff224e3e4f', N'Tài khoản demo · truongctsv', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', 0, 1, N'DepartmentLeader', N'truongctsv', N'TRUONGCTSV', N'truongctsv@demo.invalid', N'TRUONGCTSV@DEMO.INVALID', 1, N'AQAAAAIAAYagAAAAEEaPHGsKdcPMeX08cHWvCH+MuAorAqtz4h5w494Z5xrDL3H+o65TBD+k3u+x+a+uJg==', N'daeaf8f2-2b17-41b9-b21e-3a9ffd3003c8', N'66c33197-25dc-4f23-a5e0-57b284601b60', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [FullName], [DepartmentId], [SchoolScope], [Active], [Position], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'Tài khoản demo · canboctsv', N'cf5429f6-52ce-4030-bda0-c3fc009e3acf', 0, 1, N'Staff', N'canboctsv', N'CANBOCTSV', N'canboctsv@demo.invalid', N'CANBOCTSV@DEMO.INVALID', 1, N'AQAAAAIAAYagAAAAEKYSGw+IRolPlq9c77Cx8nkQIFjnNyloVoqlVTA++s4PypTGEncUUYvGAOJKH+wL+Q==', N'da5837ec-9d8b-4b6d-9032-4a62ddb6efb1', N'2288c8ee-cce8-4d07-8c92-ad3cdf1d73d3', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [FullName], [DepartmentId], [SchoolScope], [Active], [Position], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'0af9d78e-ed85-4c7f-9f14-a688d1e9518e', N'Tài khoản thử khôi phục 5dd35622', N'd539b5e5-42ba-4559-8426-64eb3792dbde', 0, 0, N'Chức vụ thử 5dd35622', N'browser5dd35622', N'BROWSER5DD35622', N'browser5dd35622@example.invalid', N'BROWSER5DD35622@EXAMPLE.INVALID', 0, N'AQAAAAIAAYagAAAAEEj7ZDqI+TdLojOD3fLCmBa5r5pl4xrxbBkQScxW9IvkMo/vFJVd6qgcgeokr31mew==', N'2C13F51D-0720-46BD-8616-4F1FFA0B93DB', N'05196e91-0e76-4827-a115-03a8ea53f99d', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [FullName], [DepartmentId], [SchoolScope], [Active], [Position], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'122ff69d-2697-4384-880a-4745614db7d9', N'Tài khoản demo · truongdaotao', N'd539b5e5-42ba-4559-8426-64eb3792dbde', 0, 1, N'DepartmentLeader', N'truongdaotao', N'TRUONGDAOTAO', N'truongdaotao@demo.invalid', N'TRUONGDAOTAO@DEMO.INVALID', 1, N'AQAAAAIAAYagAAAAEMoIWgQTG05jrze+2G3+8/j5Hu9JL9LLzb5BYAhnclkrd525Q4Cf64/EmVBnUlHKng==', N'7dc2fb95-4dd7-4a84-94e7-3b45f4bd0de0', N'b8ca43da-7f00-4e7e-96ea-20a16057f129', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [FullName], [DepartmentId], [SchoolScope], [Active], [Position], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'Tài khoản demo · canbodaotao', N'd539b5e5-42ba-4559-8426-64eb3792dbde', 0, 1, N'Staff', N'canbodaotao', N'CANBODAOTAO', N'canbodaotao@demo.invalid', N'CANBODAOTAO@DEMO.INVALID', 1, N'AQAAAAIAAYagAAAAEGqXAom5US8pOTUrg0hfHMH6Y2Bf4dbwGMpDQdTQWaJB+kNqUJmEDfF3pYhxwoUVYQ==', N'ed7d582a-cb48-42fe-ad6c-829aa676c246', N'97aab00a-f4e5-4feb-9f74-286b47849f26', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [FullName], [DepartmentId], [SchoolScope], [Active], [Position], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'57b23f48-97a1-428a-90da-ad757d833849', N'Tài khoản demo · admin', N'ef86411d-aa91-48b6-a205-920b4809a1c9', 1, 1, N'SystemAdmin', N'admin', N'ADMIN', N'admin@demo.invalid', N'ADMIN@DEMO.INVALID', 1, N'AQAAAAIAAYagAAAAEC0sV37/9YG2v3erBNSmeMZjxkOxuoiSU7BgQ26YzbJvpJ7fOuJSUUR+3/tjXxcoLQ==', N'd9dac6a8-390d-44ab-9b40-9b6073fff9e5', N'72cc753c-8b75-47e6-a727-e1c826fe1436', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [FullName], [DepartmentId], [SchoolScope], [Active], [Position], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'Tài khoản demo · lanhdao', N'e45e3866-c467-4fb6-ab30-b7830f31137e', 1, 1, N'SchoolLeader', N'lanhdao', N'LANHDAO', N'lanhdao@demo.invalid', N'LANHDAO@DEMO.INVALID', 1, N'AQAAAAIAAYagAAAAEPvYX1ndGCShVSpkalrB7YRqfXrPylImuqnqMITJdBu0X3QGyXa463P0W1pepjHfvg==', N'91ac51f5-1582-4c24-9040-e8e3f4884260', N'3e661228-253b-408f-b513-cc1abf5e5622', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [FullName], [DepartmentId], [SchoolScope], [Active], [Position], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'766d5e25-a963-4b85-99aa-a3a47a437e48', N'Tài khoản thử khôi phục 08c48697', N'd539b5e5-42ba-4559-8426-64eb3792dbde', 0, 0, N'Chức vụ thử 08c48697', N'browser08c48697', N'BROWSER08C48697', N'browser08c48697@example.invalid', N'BROWSER08C48697@EXAMPLE.INVALID', 0, N'AQAAAAIAAYagAAAAEIppLHAuq30dFu5+CxA91w/c9ubrQSgD91KIN88Me78HjgxU3HSEpbx5tmLLgAYutQ==', N'B1E9A29F-132D-4B9D-AE27-8A0E1B7B9A27', N'b146b121-28bb-4754-9dcf-1a94efe405ea', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [FullName], [DepartmentId], [SchoolScope], [Active], [Position], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tài khoản demo · canbocntt', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', 0, 1, N'Staff', N'canbocntt', N'CANBOCNTT', N'canbocntt@demo.invalid', N'CANBOCNTT@DEMO.INVALID', 1, N'AQAAAAIAAYagAAAAEGrbg0i3aaZa6LoAGhiX3ZogR5QvEklrT39ZxsvDcS6aXEhE2j0/vbTvotNpE/+7yA==', N'99821d68-285d-4023-89d7-91ca42fd06ae', N'2c6a0190-4d90-41f7-96a6-d494289bee45', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [FullName], [DepartmentId], [SchoolScope], [Active], [Position], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'c0150f53-3364-4940-8244-f8d71f16385a', N'Tài khoản demo · truongcntt', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', 0, 1, N'DepartmentLeader', N'truongcntt', N'TRUONGCNTT', N'truongcntt@demo.invalid', N'TRUONGCNTT@DEMO.INVALID', 1, N'AQAAAAIAAYagAAAAEBqU9acL900ubxiJg1LxEu6y64IT/2t9+NefQzol8/bbujb9Wk9zwOd/BH7RIZe0jQ==', N'55eda8f5-46e1-478b-848b-e8b014cfd7bc', N'5e017d63-e81a-4d95-98bc-18c4607a9f7f', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [FullName], [DepartmentId], [SchoolScope], [Active], [Position], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'Tài khoản demo · canbotaichinh', N'311312e8-4816-490e-83a1-ac64cbcac40e', 0, 1, N'Staff', N'canbotaichinh', N'CANBOTAICHINH', N'canbotaichinh@demo.invalid', N'CANBOTAICHINH@DEMO.INVALID', 1, N'AQAAAAIAAYagAAAAEEFOyG2dhuhPiXYVodPqBL0E1jsIrk/Ct8XXJZFN7uL2/OW16/D7bl6K2iiHxey3Yg==', N'16a6de83-6dea-42fd-95e0-ce7ef917dcc5', N'8437093e-75e7-4b9a-a812-f0129c2ab749', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [FullName], [DepartmentId], [SchoolScope], [Active], [Position], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Tài khoản demo · vanthu', N'ef86411d-aa91-48b6-a205-920b4809a1c9', 1, 1, N'ClericalStaff', N'vanthu', N'VANTHU', N'vanthu@demo.invalid', N'VANTHU@DEMO.INVALID', 1, N'AQAAAAIAAYagAAAAEPHzXZ0MFOKCvAG1XelZoiDr1K1406eyujrjFe5poBiz+mqLZ2+Hd7hXtA5DVNBp7w==', N'68ffb0c9-8080-4222-9ed3-dee9eddedc19', N'48c3c547-9058-443f-b423-c08b10a60098', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [FullName], [DepartmentId], [SchoolScope], [Active], [Position], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'e3ceddcd-23fa-469d-8517-04748683763a', N'Tài khoản demo · truongtaichinh', N'311312e8-4816-490e-83a1-ac64cbcac40e', 0, 1, N'DepartmentLeader', N'truongtaichinh', N'TRUONGTAICHINH', N'truongtaichinh@demo.invalid', N'TRUONGTAICHINH@DEMO.INVALID', 1, N'AQAAAAIAAYagAAAAEA8MyHaZMX4inYvmhJ3/YcirzlEEkp5CUOiErVRa/G4NvRNrvMWNpqBwooIjL/1M0A==', N'bb49401d-0f0a-4030-bb7e-21bc9023e7a1', N'07780f2e-581c-48c1-be08-dad738f24137', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUsers] ([Id], [FullName], [DepartmentId], [SchoolScope], [Active], [Position], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (N'e3dc7b49-0d39-4ae6-882d-58a04932cccf', N'Tài khoản demo · tracuu', N'bb9e2c2e-a19b-4650-94ad-8b76f6a19989', 0, 1, N'ReadOnly', N'tracuu', N'TRACUU', N'tracuu@demo.invalid', N'TRACUU@DEMO.INVALID', 1, N'AQAAAAIAAYagAAAAECls+lxwNUs4D59JWop0dpjmuT9LevaRO7U29228IfWavE2LAMgVHi6NPXFR2rSltg==', N'fa2c9e7e-885c-49b8-abba-5b8504fbe495', N'6939a817-5997-4014-9c36-66616c819399', NULL, 0, 0, NULL, 1, 0)
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'1ce89528-0904-4875-9610-82f5cd5cca25')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'071e045d-ba56-44b6-a9c1-d1ff224e3e4f', N'76a840cc-5f8e-42f9-80c4-71858ae629db')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'122ff69d-2697-4384-880a-4745614db7d9', N'76a840cc-5f8e-42f9-80c4-71858ae629db')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'c0150f53-3364-4940-8244-f8d71f16385a', N'76a840cc-5f8e-42f9-80c4-71858ae629db')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'e3ceddcd-23fa-469d-8517-04748683763a', N'76a840cc-5f8e-42f9-80c4-71858ae629db')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'7cebd6e9-93c7-4d07-963a-42d02c8c788d')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'7cebd6e9-93c7-4d07-963a-42d02c8c788d')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'7cebd6e9-93c7-4d07-963a-42d02c8c788d')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'7cebd6e9-93c7-4d07-963a-42d02c8c788d')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'57b23f48-97a1-428a-90da-ad757d833849', N'90d35087-d05d-4878-8af8-a6deaa25cdce')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'b42e9a3f-b174-4fce-861b-4866715d1122')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'0af9d78e-ed85-4c7f-9f14-a688d1e9518e', N'e7b97552-5cbe-44f3-be6f-7640eaf52836')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'766d5e25-a963-4b85-99aa-a3a47a437e48', N'e7b97552-5cbe-44f3-be6f-7640eaf52836')
GO
INSERT [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (N'e3dc7b49-0d39-4ae6-882d-58a04932cccf', N'e7b97552-5cbe-44f3-be6f-7640eaf52836')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'28a06925-5dee-468f-bec7-01310df71c21', N'2e2b8495-2982-40c5-8a12-fe023102161e', NULL, 4, N'Dự thảo điều chỉnh changes.pdf', N'4f82d19682ce4fe79d8b5149fecfc797.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:06:04.1838605' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'c5e8ac7b-24c3-4b72-9c06-035ab4c4d149', N'6c975ea1-89d4-420a-85d8-0385d5ef486a', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-11-16T10:04:26.6208560' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'607f9931-f564-4413-9924-0685d41416d0', N'bbd92715-df3a-41a0-a4a7-e94c2f95d0a4', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.4644293' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'a7c169ea-b403-4dd7-86ce-098d3f87f453', N'83b2e262-2644-45cd-8cf8-416ec7da8452', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:04:26.6176916' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'a58b50fd-a73c-469a-b08a-0c3a4e4a00a8', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', NULL, 6, N'Dự thảo điều chỉnh approve.pdf', N'ff55685b884e4e8d8a5dc4db7d601bae.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:34.7653955' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'6a6f8310-5247-401f-9a0d-0c965b054325', N'3c9c6261-1059-47ec-afcd-b89f49975e89', NULL, 6, N'Dự thảo điều chỉnh approve.pdf', N'227c268430d844b98f0828a57f4ed026.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:54.8452957' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'de02fbb2-c544-4408-b986-110e6eb7bc09', N'3c9c6261-1059-47ec-afcd-b89f49975e89', NULL, 4, N'Dự thảo điều chỉnh changes.pdf', N'1e03f1c4968d4ce09db275f3f7647e3d.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:51.9122469' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'78b09c2a-1913-4ee2-a7e9-11913bd84631', N'34369aab-719e-45db-a593-d4329bebbc2f', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'd3ef2596-38fb-4b23-a147-2f21185746f4', CAST(N'2026-11-16T10:04:26.6215284' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'4a7f62c4-67f0-460e-a835-15b932c8c917', N'6d50b5f6-9570-4bd7-ada3-0a6f7928237f', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5459240' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'f8917acf-de6c-47c1-b933-1a172ea3d6ef', N'61620f60-2f9f-4018-8645-4e9e6c493279', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-11-16T10:04:26.6170034' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'42d1b060-7086-4ff2-b0bf-1a4485f39e45', N'2e2b8495-2982-40c5-8a12-fe023102161e', NULL, 7, N'Phiên bản thay sau duyệt.pdf', N'cacf2752202f4e28a4103e284d2d5d58.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:06:21.8618379' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'6e73ac01-3509-404d-9d48-2185ad146a82', N'4fd406bd-f820-4f16-9cc5-6de0693b970b', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5428811' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'7927238b-d3cd-45ea-a42b-26f324e6faf7', N'3406dfe2-4ddf-4706-8b08-78ce9b9ea738', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.4662204' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'b35060f0-f5f9-4a9f-b041-2ae9ab787b84', N'4bfb1c48-e452-4509-8201-d3282c88036a', NULL, 2, N'Công văn đến tiếng Việt.pdf', N'f78aa6fc5c2a4628803038d09326d3fc.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:47:25.1132684' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'71caab0a-9332-4a60-82f7-30d1f6bed09e', N'1c642f3c-f00c-42ab-b028-3f3822ad5e66', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'd3ef2596-38fb-4b23-a147-2f21185746f4', CAST(N'2026-11-16T10:04:26.6187533' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'41e312b8-e3e2-438a-8825-3456c8b22c54', N'd210176d-bc4c-40db-8035-d75529bd55d9', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5492207' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'ccf21f01-2108-4f14-9d1c-3935f0bcb667', N'e816bc12-d4a3-4872-9ae7-c4d2a7039386', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-11-16T10:04:26.6164728' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'85da9489-af84-4924-88b4-3de9e8d6aef4', N'e59f5d1a-163e-4b8d-84b6-cf4c6a425632', NULL, 2, N'Tài liệu tiếng Việt dài Tài liệu tiếng Việt dài Tài liệu tiếng Việt dài Tài liệu tiếng Việt dài Tài liệu tiếng Việt dài Tài liệu tiếng Việt dài Tài liệu tiếng Việt dài Tài liệu tiếng Việt dài .pdf', N'e38679dabb54414fad138ef4f5854bc0.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:07:04.1775742' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'7842f473-5d11-4597-addb-3e962f08d316', N'685623f0-92c3-4bb9-82d5-107dee29b8df', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5505074' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'f4eebabf-d00b-49d4-ae4d-3fc7fbd70427', N'ce5d06bb-71d3-4020-83aa-2ad6b5689c6d', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-11-16T10:04:26.6235928' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'52192fed-2ca4-4a56-98f2-4ae4974a6be7', N'19afa379-ef9d-488c-8b11-b185a04193cd', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5463303' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'fdda4056-0439-41d6-bbde-4b8d15faeef6', N'31609982-5c50-4784-9406-9fde542e3500', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-11-16T10:04:26.6198083' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'c661529e-74a2-44bb-ba65-4ffd1e572a83', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'bfea3ed2-6c9e-402f-8fdf-d0faab7cf820', 2, N'Kết quả xử lý tiếng Việt.pdf', N'596fe7de589b4f6b81974c698a4608c6.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:23:27.1021877' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'fdb8ced4-0dee-4fa8-983b-50287453a3d4', N'290aa4f6-e435-4144-b68c-509e89a76aa9', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-11-16T10:04:26.6183910' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'7d2839bd-c04c-44c5-9dc3-5070811b08ec', N'72adf1c4-79e8-4072-943e-962f85bd68fc', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5529554' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'fc86d3b9-9d89-4db9-b4a9-50eef6fa6fb3', N'2e2b8495-2982-40c5-8a12-fe023102161e', NULL, 2, N'Dự thảo lần đầu.pdf', N'dfbc368fa82944d38fe7ef2e33523f15.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:45.3837674' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'fa3cc0c7-f781-49ec-bcc1-5270eb3278b6', N'84e8bffb-7a38-4f1c-8ac8-64a361353981', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5454554' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'f55afd7d-1eb9-44d6-85cf-55cfeac4b934', N'a82324f0-d67c-459f-ab66-b3724ab6884b', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'd3ef2596-38fb-4b23-a147-2f21185746f4', CAST(N'2026-11-16T10:04:26.6201738' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'3a338adf-a9c3-4eda-b51a-56adaa010800', N'c786a280-ec4d-4557-b7e3-6affa67590ee', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5519118' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'8352adff-a70d-4955-8f3c-5ab3be3af5c5', N'4ee0a6c8-b408-48a4-96bb-afe8015d0df4', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5521901' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'8258652b-e34d-47e4-b8db-5b3122cf1186', N'a0f1a0b9-fcc9-4a47-8cc8-d8ff4ad15d5e', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5415957' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'0a8e0565-ea7c-4d03-8380-5f1f8ab0862b', N'24a9bca5-ca3f-401c-8828-f3cf9fc5fc4c', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'd3ef2596-38fb-4b23-a147-2f21185746f4', CAST(N'2026-11-16T10:04:26.6173337' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'c16cbe8e-cf7a-413f-9b42-6450f47050fd', N'5ab78362-d88a-481a-8b86-bb544db21ae0', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:04:26.6218577' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'7db4b74a-f684-4b51-8eb1-65fda8b5e12e', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', NULL, 7, N'Phiên bản thay sau duyệt.pdf', N'4bad506f1f7241bdb724aaf1021b6548.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:41.7951051' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'ca83ff22-bf0e-4340-aa0f-66a833d856e5', N'c3aa3717-c372-4047-bd67-834cbd08768b', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5253508' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'7ad38528-94f6-4a7a-a98e-682a2c5d1230', N'81a77bdb-f751-4257-90e1-b8d8886c363f', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'd3ef2596-38fb-4b23-a147-2f21185746f4', CAST(N'2026-11-16T10:04:26.6259026' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'cb0c796d-c673-4557-9047-6a3189b76dff', N'7e5ae459-d2ae-4500-836f-0b9f7de643a3', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5399979' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'c268eeaf-6c35-4a26-af67-6b6577ef3db8', N'2fa8d912-8b99-4e9b-8451-cd0ab744e315', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:04:26.6268276' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'4a2cb590-64f2-4ca6-8b85-71ba5b9c7969', N'e67f04b8-66b1-4e0b-926e-e5182ca70a87', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5512230' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'98d177c1-0928-4084-ad3f-72632ac57f47', N'd1bcd859-77cd-418f-9a01-acc15c12c251', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5245844' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'dc2a880c-94c9-4010-b47f-7302e521e573', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', NULL, 2, N'Dự thảo lần đầu.pdf', N'bfb615992e004a8a965482462cf54ff1.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:07.1516178' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'86b8224c-9a16-4e41-b4bf-7a295643834c', N'6eff97ae-bd8f-4413-ab4b-f5fcc1d3e6d1', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5488002' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'293de401-d2e0-447a-8db4-7ba0c1461c77', N'7c563de3-7df9-4f34-8378-87ef44d36895', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5441062' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'f59b129a-b1cd-4ffe-ac5c-7c91e089a599', N'2f64041e-621e-4d4b-a017-88c876c44794', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5501535' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'a308ed5f-0dc0-4a4d-99a0-7db734466b3c', N'3c9c6261-1059-47ec-afcd-b89f49975e89', NULL, 2, N'Dự thảo lần đầu.pdf', N'3beca79a7511465d99df3f9bd1d3c53f.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:45.2958136' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'91799ee0-a7d9-474e-80cb-7f6f710d3d9f', N'71fa4f66-8647-4cf9-ae2c-7c8bee612f36', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5436963' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'2b77e332-1f6d-4f7c-920a-80fc6b58f476', N'b6e35e81-c6a2-4e62-b3da-47ae9e28df1f', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'd3ef2596-38fb-4b23-a147-2f21185746f4', CAST(N'2026-11-16T10:04:26.6290211' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'031ef27b-1611-4c24-aea0-8238f7679bbc', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'0d0dcf95-09bf-482a-a867-d27a5778a953', 2, N'Kết quả xử lý tiếng Việt.pdf', N'24ecbb6355c24d28847c7bfe0058e6e0.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:34.4462318' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'f6ec316f-002a-45b0-8a27-8cb4fd037eec', N'5a9707aa-7530-497e-8880-9f0e140539c1', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5508676' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'30c459ea-ddba-4669-b778-8db044c6d98a', N'a6214459-6807-4e0b-aa1a-943cdad69c8d', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5273065' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'793241c5-cf96-459e-94d6-8e9cdbbb2f63', N'c1b8254a-e3ea-4a33-8f12-2b95d906aa41', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-11-16T10:04:26.6298511' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'b38a1bb1-53d8-407b-91ee-90105d4b5f84', N'238a66df-7577-407b-910d-2712d1fd82c1', NULL, 2, N'Tài liệu tiếng Việt dài Tài liệu tiếng Việt dài Tài liệu tiếng Việt dài Tài liệu tiếng Việt dài Tài liệu tiếng Việt dài Tài liệu tiếng Việt dài Tài liệu tiếng Việt dài Tài liệu tiếng Việt dài .pdf', N'3f16e4005a464b6d8bdad355773268c9.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:48:19.1528667' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'14c9b27f-9795-4521-9e41-90b1af626cd6', N'b1e2fd81-354a-41bd-9f8c-674cb73e1b32', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5516240' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'ef12ae0b-7f91-49df-a0d3-945928d00d3e', N'c7348fdb-01b8-4660-afe7-1bd5a076fd98', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5422121' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'eab16b06-c298-4dc4-9490-999c6abff85a', N'da7ae49d-5dcd-4446-bce7-165612182d23', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-11-16T10:04:26.6212289' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'2cc4a2da-464b-4762-ba22-9c1b97376960', N'88886880-ea08-43f4-b9ec-4e0ec3f6f85a', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'd3ef2596-38fb-4b23-a147-2f21185746f4', CAST(N'2026-11-16T10:04:26.6228672' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'3608e542-a8d0-4c9e-832c-9c3670d05084', N'50b3f770-e46e-4356-8a2b-a8228d062181', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.2617698' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'ab752347-4369-4b71-a3b7-9dbdc367e17a', N'dea44cf1-00ce-4584-a1f5-75db895f2e5f', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5480786' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'8359dd83-6723-4b30-b2fe-9f6735f9edc5', N'89cb0f7f-2f93-4f17-9e88-fb3ead19ee43', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:04:26.6191639' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'bd3440d8-b3a6-4528-bdb1-a326f01cbf9f', N'26879224-5e4d-4f46-85d8-f54b01129011', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-11-16T10:04:26.6251623' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'6693848d-3625-4cec-b074-a45520d57def', N'2e2b8495-2982-40c5-8a12-fe023102161e', NULL, 6, N'Dự thảo điều chỉnh approve.pdf', N'b283cf9e02bd4816b0ad243a782afe9f.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:06:13.7695725' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'55b1cec7-0309-4f63-8231-a87385207137', N'44efe2b5-67a1-4fe4-9f73-5e24df9b3906', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5433198' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'901fcb58-df50-425c-9bfe-ae1cc7701620', N'dd39d58c-d9d7-490b-835f-7ea5d7f799e2', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-11-16T10:04:26.6285831' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'42df052b-0229-41b9-a8c3-afefe0461936', N'1067d1b0-885d-4cc3-9416-a98a5be2af20', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5446994' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'7cf31e0d-2f99-49da-b4aa-b4bd84584035', N'eb8da295-23d8-4575-a59a-93de099cbce2', NULL, 2, N'Công văn đến tiếng Việt.pdf', N'15587fb446f04e46a3bb1a332aa497ad.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:22:56.4507538' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'34c4ec93-475b-44fe-becf-b56229d5b46f', N'359871b8-64fb-4fc5-95d6-be2fb32a4172', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-11-16T10:04:26.6278138' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'32ad9875-109d-44b4-a399-b574226d437e', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', NULL, 4, N'Dự thảo điều chỉnh changes.pdf', N'13f8563518a44efeb88c978b447db0fb.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:26.3718189' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'29a3551c-2d99-41f1-934a-b72cb3627a0d', N'8c1b4037-6dbd-47ff-b69d-34b8866feefa', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5495006' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'90f421d3-096a-4918-b23d-be0cdc130f57', N'41440d21-c164-497d-9b3c-cd1cc2d5bbc2', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5408665' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'f05a8891-4660-43ee-87ee-c4c9905e674e', N'0147faaa-5318-4985-b272-cdbdadbd7826', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:04:26.6232656' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'80710da7-01fc-4952-903f-c5c4d7c089c3', N'e8345d6f-2fa3-45de-8528-dcd31de68686', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-11-16T10:04:26.6194710' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'92e53c3d-f679-43ec-934a-c7deb2404d68', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'e906934c-ef78-40ea-8ad5-3305e2930351', 2, N'Kết quả xử lý tiếng Việt.pdf', N'0417eb5576044530aa7475270045ff9d.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:17.9010761' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'1f31afbf-3696-470c-9654-cc2742e646b2', N'86c91a3b-e090-4dd9-b833-8e83f9454489', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5525825' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'dff06b53-8501-4356-a00f-ce71f0e72ce4', N'5b19116e-25ac-4778-8067-c138f5c8eb0b', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5473329' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'f298084e-7ad1-4a8f-b859-d5f3b074bc49', N'3c9c6261-1059-47ec-afcd-b89f49975e89', NULL, 7, N'Phiên bản thay sau duyệt.pdf', N'50ab3cd748a04926a152906645e21b8d.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:57.0264874' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'9706defa-a173-4208-a24a-d5fb40cd93ae', N'7aba27c5-71ef-4fe7-8a3f-ae76ab361d4e', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:04:26.6294503' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'a09b8365-ae7b-48d5-8f82-d643e7bdac29', N'f42fb257-172d-4849-949a-dedb0c7af46c', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5470446' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'ff88a820-8f03-444e-9b5d-d9a16b3e533b', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', NULL, 2, N'Công văn đến tiếng Việt.pdf', N'638bb17485574fa6a43bf079cbc959da.pdf', N'application/pdf', 609, N'84FC02FAE49815B6D1A28F5D45E45F5644DDB0AC717A85D57EC9A6FF12398495', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:53.1123848' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'beabe4ef-d5e3-45b9-a577-e13b60663f02', N'1fa6b1d9-a6a8-495f-a666-464f18592b6f', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5257754' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'f84d3b3a-2886-4109-981e-e1cf5e343808', N'4c527edd-5fbf-4fe5-b396-c4ef25af56fb', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5497899' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'51864f40-da5f-4233-93c6-e3a3142a28a2', N'ef9d8d7b-9045-41d9-b133-5365cab854ab', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:04:26.6205140' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'eb78d56d-c640-482b-ab9c-e61edc5bcfc8', N'c2f434fd-7732-4739-9852-330a2c933d6a', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5443990' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'6f51bb5d-ee02-43ef-abdb-e7bcc7d9f5d1', N'5d172b79-2b76-4ba4-9d9b-84425c04f0da', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:04:26.5538571' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'138f4d54-56c7-4c82-9074-e88b0541d504', N'92d76ff2-f29f-430a-8bd5-aac95b189019', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-11-16T10:04:26.6221876' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'f09376d2-d7ce-4f68-88ed-ef39fbe7397b', N'8fe5067b-b327-4270-bbb9-443862da894e', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5484415' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'88dac73a-33bc-458b-885b-ef961c773f98', N'11aa6a5c-0ecf-43b0-b4ba-0b0156ea9479', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', CAST(N'2026-11-16T10:04:26.6180357' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'ebc8dd95-8bde-4ac4-b6ae-f0d06d78c36b', N'c2d0cd67-185b-4f43-b40c-454c31d68475', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5477112' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'4bae4fff-6fa9-41c2-9de3-f1c0ee273d08', N'84360cd2-696a-4ed2-ba64-c518d2e9006b', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-11-16T10:04:26.6225295' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'8739c367-6294-4f07-b9a6-f966f1ba6d99', N'530a479f-4894-4f33-bbb6-febc1a51ad30', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5467490' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Attachments] ([Id], [DocumentId], [WorkItemId], [Version], [OriginalName], [StorageName], [ContentType], [Size], [Sha256], [UploaderId], [CreatedUtc], [ScanStatus]) VALUES (N'80208cbf-534a-4dba-a0dd-fcd348566abd', N'5ee9b41b-3a77-4984-ba4b-7b071839081d', NULL, 1, N'Tài liệu minh họa.pdf', N'8cb93a455c264f328ba5329d8a481a21.pdf', N'application/pdf', 621, N'4246C009ED368DCE2F211A6F64397076D05B2A408C4CDA012AF431BDEA3C37F6', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:26.5450665' AS DateTime2), N'Chưa quét mã độc')
GO
INSERT [dbo].[Counters] ([Id], [RegisterId], [Year], [LastNumber]) VALUES (N'f2a954dc-03ff-4722-8426-274660b604fe', N'f4e180a0-dfff-4146-afd6-d1d741db5e7c', 2026, 43)
GO
INSERT [dbo].[Counters] ([Id], [RegisterId], [Year], [LastNumber]) VALUES (N'1f4cd551-5cfc-4983-8803-96e2cbeef4d2', N'59b3ce99-1a67-4667-9ae6-83e1d1e1674e', 2026, 73)
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'a72c0cec-61c9-473a-bbdf-02f28253533a', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Tải phiên bản tệp', N'Phiên bản 2', CAST(N'2026-11-17T14:22:56.5524409' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'4d6157b0-a6b2-43e6-a00d-044b4c4debe8', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Lưu trữ', N'', CAST(N'2026-11-16T10:06:43.7059819' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'a10992bf-2a38-461b-9546-04d990b4d001', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 2', CAST(N'2026-11-16T11:47:45.2959591' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'54b0f73f-777b-4337-b31e-05af100b3c47', N'34369aab-719e-45db-a593-d4329bebbc2f', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-22T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'f629affc-f07a-42ce-a73b-05bbcc8c2cec', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Thu hồi', N'Thu hồi tài liệu giả lập trong nghiệm thu', CAST(N'2026-11-16T10:06:41.7451169' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'4ddf58d1-afa8-436a-b4d3-05c2fc8ac94d', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Đăng ký vào sổ', N'', CAST(N'2026-11-17T14:22:59.9374269' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'638323e1-ce18-451c-ba1e-073dde907b1b', N'3406dfe2-4ddf-4706-8b08-78ce9b9ea738', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-14T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'bef4e0fa-e904-4f87-978b-0a8941e9dbc6', N'530a479f-4894-4f33-bbb6-febc1a51ad30', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-26T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'210d015b-f8f3-4f10-9d9c-0cdc21abeaf0', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Ghi nhận đã gửi', N'', CAST(N'2026-11-17T14:24:50.9105438' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'9912a2c8-1be9-4c92-afcf-0e8e46e2911e', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Cập nhật phiên bản', N'', CAST(N'2026-11-17T14:24:24.5604320' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'fed1429b-4a2b-4e41-bb15-1180d4c48e9a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Ghi nhận đã gửi', N'', CAST(N'2026-11-16T11:47:59.7241425' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'4afa5611-c10c-4e76-93b7-11f5e334b839', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Lưu trữ', N'', CAST(N'2026-11-17T14:25:06.3315967' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'bef41830-a2b7-4938-82f5-12afa900b910', N'5ab78362-d88a-481a-8b86-bb544db21ae0', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-21T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'ae09a0f9-464c-4d56-aede-132fe7cd00ed', N'c3aa3717-c372-4047-bd67-834cbd08768b', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-12T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'bfd2dfae-31e3-490c-84bc-13f2da841aec', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Phê duyệt', N'', CAST(N'2026-11-17T14:24:45.1456386' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'96f6015f-602a-4189-9c05-1439662f78fd', N'238a66df-7577-407b-910d-2712d1fd82c1', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Cập nhật phiên bản', N'', CAST(N'2026-11-16T11:48:21.9839987' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'884951b2-8a21-4b82-b3ef-1492862ab304', N'e816bc12-d4a3-4872-9ae7-c4d2a7039386', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-06T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'f5d0b5c6-c3ba-4d3e-999c-14b5c8b63ff5', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Duyệt gia hạn', N'Đồng ý thời hạn mới', CAST(N'2026-11-17T14:23:22.2364914' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'97b48eca-3f34-4caf-a79f-152442848e27', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'Phê duyệt', N'', CAST(N'2026-11-16T10:06:20.0026959' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'2d30957c-2b49-4faa-ae2c-16ce690f50e7', N'83b2e262-2644-45cd-8cf8-416ec7da8452', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-03T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'29ab89ec-2230-4846-a9b4-192fa4cf0c4f', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Trình phê duyệt', N'', CAST(N'2026-11-16T10:06:24.1025016' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'41840040-0fa1-40d2-9555-1a22b5f30acd', N'81a77bdb-f751-4257-90e1-b8d8886c363f', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-14T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'3d4948f1-8a07-4949-8aee-1aa221653ef0', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Ghi nhận tiếp nhận', N'', CAST(N'2026-11-16T11:48:01.1285383' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'e23a81f6-e034-4498-9e9d-1c3c30223079', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Tải phiên bản tệp', N'Phiên bản 2', CAST(N'2026-11-16T10:04:53.1128383' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'bfa3c7b4-31d6-4a34-9f56-226f0127875d', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Cập nhật tiến độ', N'Đã rà soát 60%', CAST(N'2026-11-16T10:05:16.0374305' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'bd36d073-120b-45a1-9a57-227ce6372b66', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Trình phê duyệt', N'', CAST(N'2026-11-16T11:47:52.4467474' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'e295a245-7986-45cf-bdf9-25fa3218bf67', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 2', CAST(N'2026-11-16T10:05:17.9020653' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'08d95562-05e7-4fc7-8d21-261360eabbe5', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'Mở lại hồ sơ', N'Mở lại bản thử để kiểm tra thu hồi', CAST(N'2026-11-16T11:48:02.3124095' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'b98d41cd-7b77-4c6a-8575-26749209698f', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Cập nhật phiên bản', N'', CAST(N'2026-11-16T11:47:51.4959374' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'0cbabac5-48c7-4ff9-a3dc-28ba4ad6514d', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 7', CAST(N'2026-11-17T14:24:41.7951876' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'cc54426f-5e91-4628-876d-2a22790cd231', N'c7348fdb-01b8-4660-afe7-1bd5a076fd98', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-06T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'384c11aa-ef80-4f8f-9d80-2acae2bd5d22', N'7c563de3-7df9-4f34-8378-87ef44d36895', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-02T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'236edbc7-cebc-4bf4-8344-2b10607144ff', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 4', CAST(N'2026-11-17T14:24:26.3720106' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'cd2e3fbe-1ddf-4d5c-8412-2bcbcbf8eb5c', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Xin gia hạn', N'Cần thêm thời gian đối chiếu', CAST(N'2026-11-17T14:23:14.2546621' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'46055bc7-2a67-4960-bfa6-2c10af4b9800', N'24a9bca5-ca3f-401c-8828-f3cf9fc5fc4c', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-04T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'9bf822d3-4313-49ee-a5f4-2c51c3c4fec1', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Lưu trữ', N'', CAST(N'2026-11-17T14:25:03.2814825' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'50de36df-538e-4e53-a107-2ce47b3ebea2', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Yêu cầu bổ sung', N'Bổ sung số liệu còn thiếu', CAST(N'2026-11-16T11:47:35.6688069' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'cafabc3a-c548-4199-9863-2d36201831a7', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Cấp số và phát hành', N'', CAST(N'2026-11-17T14:24:48.6858108' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'f51e71dd-39cc-4450-9135-2e2ee8028bae', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Lưu trữ', N'', CAST(N'2026-11-16T11:48:04.9368849' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'a205a15b-4936-49d5-abc5-2eb427bbf45e', N'5d172b79-2b76-4ba4-9d9b-84425c04f0da', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-07T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'bb066c17-d593-4172-95bb-2f31e0f53edd', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Phê duyệt', N'', CAST(N'2026-11-16T11:47:57.9947512' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'9c207102-4409-4124-adf2-310c0a2e8dba', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Xin gia hạn', N'Cần thêm thời gian đối chiếu', CAST(N'2026-11-16T11:47:31.0551217' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'410564c3-d0c2-4b1f-aaed-31d96be3cba6', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Thêm nơi nhận', N'Đơn vị nhận bên ngoài giả lập', CAST(N'2026-11-16T10:05:47.6782629' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'0de2b6b3-41e4-4b82-9679-33e037841b2e', N'41440d21-c164-497d-9b3c-cd1cc2d5bbc2', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-08T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'47f786c2-49f1-4683-af26-34829d1c9e27', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Từ chối gia hạn', N'Chưa đủ căn cứ', CAST(N'2026-11-16T11:47:31.8669545' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'502c4ade-29ac-4b0c-abef-34b316267997', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tiếp nhận công việc', N'', CAST(N'2026-11-16T10:05:02.6311924' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'dbb474f3-f29c-4e9b-8841-353b13f3041b', N'238a66df-7577-407b-910d-2712d1fd82c1', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Tạo bản nháp', N'', CAST(N'2026-11-16T11:48:18.0259050' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'ea7765eb-266f-43d7-8b00-3565b4f452d8', N'ef9d8d7b-9045-41d9-b133-5365cab854ab', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-25T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'4b21aa38-6f9c-49bf-987c-358bfc753a27', N'86c91a3b-e090-4dd9-b833-8e83f9454489', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-09T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'512687b8-d1a1-482a-b8d1-370969dfc472', N'2f64041e-621e-4d4b-a017-88c876c44794', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-16T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'd70c891d-cbbc-4fc9-9869-39908a34899f', N'1067d1b0-885d-4cc3-9416-a98a5be2af20', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-31T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'92b767ea-f10d-4bae-ba14-39b7e45ce8cc', N'72adf1c4-79e8-4072-943e-962f85bd68fc', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-08T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'585a0e9f-31ee-4574-aeaa-39c512d1f7a1', N'4c527edd-5fbf-4fe5-b396-c4ef25af56fb', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-17T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'580c5b1d-1c6b-4791-b31a-3a2d5e5afddc', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Xin gia hạn', N'Bổ sung căn cứ gia hạn', CAST(N'2026-11-16T10:05:10.7973067' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'dc99712c-cab4-4f9b-b6e6-3b45c6b6716d', N'26879224-5e4d-4f46-85d8-f54b01129011', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-15T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'852f3e9b-2cf5-48b2-a19c-3b6e956893d6', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Thu hồi', N'Thu hồi tài liệu giả lập trong nghiệm thu', CAST(N'2026-11-16T11:48:02.8385450' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'923ca718-5da2-463c-b3c0-3c5ae7dcc163', N'b1e2fd81-354a-41bd-9f8c-674cb73e1b32', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-12T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'34eb45a1-250a-473b-9ab8-3c909a4c838a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Trình phê duyệt', N'', CAST(N'2026-11-17T14:24:43.2487345' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'8cad2a81-e896-49b0-94bf-3d46eee2ddd6', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'Phê duyệt', N'', CAST(N'2026-11-16T11:47:56.5769875' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'99e8b72f-7add-4d18-aa2c-3e5cd385d9df', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 6', CAST(N'2026-11-16T10:06:13.7696696' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'4245fa06-1bdf-4f6c-8329-3f346991bf97', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Từ chối', N'Từ chối bản thử để nghiệm thu nhánh nghiệp vụ', CAST(N'2026-11-16T10:05:58.7996623' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'a15643c6-de69-4b44-b33d-402c0a54eff3', N'ce5d06bb-71d3-4020-83aa-2ad6b5689c6d', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-16T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'6ea88051-622b-4ea8-8112-41adfc34b7e2', N'e67f04b8-66b1-4e0b-926e-e5182ca70a87', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-13T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'0f16978e-3728-464d-a5d2-41cb1a9fd1a6', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Trình phê duyệt', N'', CAST(N'2026-11-16T10:06:15.6050711' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'5b800630-ac73-4c80-b7f6-4364a3cd1b01', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Cập nhật phiên bản', N'', CAST(N'2026-11-17T14:24:33.0648386' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'd96ee441-7e5f-4b4e-80ce-45aa1a977345', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Xác nhận kết quả', N'', CAST(N'2026-11-16T11:47:36.8194788' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'f00a7c0f-6999-4289-8421-4675467ef644', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 2', CAST(N'2026-11-16T10:05:45.3838782' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'fea2db45-885d-4018-ba92-4791a8d927d7', N'1c642f3c-f00c-42ab-b028-3f3822ad5e66', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-30T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'c651862b-cbad-4824-8098-4979f62e0011', N'31609982-5c50-4784-9406-9fde542e3500', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-27T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'6c450634-ab86-49a7-a30a-4a92c2691ac4', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Xin gia hạn', N'Bổ sung căn cứ gia hạn', CAST(N'2026-11-16T11:47:32.5273664' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'f672b0d1-2a20-40ba-b721-4afa1894b41e', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Trình phê duyệt', N'', CAST(N'2026-11-16T10:05:55.3552810' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'8bae1b24-85f4-4236-9e8f-4b447c97e3e0', N'd210176d-bc4c-40db-8035-d75529bd55d9', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-19T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'e23d8635-813e-474b-b0f6-4b82ec1e3b34', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Xác nhận kết quả', N'', CAST(N'2026-11-16T10:05:28.1745387' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'a5089e4a-5b2e-4547-9869-4c4d159c72b4', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Cập nhật phiên bản', N'', CAST(N'2026-11-16T11:47:54.0519301' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'822b66f3-e0f5-4e4d-ab8c-4d2845c30185', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 2', CAST(N'2026-11-16T11:47:34.4468713' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'7189f0c3-6b33-4885-bee4-50655a5cceee', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Phân công xử lý', N'Chủ trì nghiệm thu giao diện', CAST(N'2026-11-16T10:04:58.8041568' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'0afc4863-c182-42e1-a1b3-5083427e8934', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Trình phê duyệt', N'', CAST(N'2026-11-16T10:06:06.0872472' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'3d27057e-3c43-42f5-8b08-50eec7620682', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Từ chối', N'Từ chối bản thử để nghiệm thu nhánh nghiệp vụ', CAST(N'2026-11-16T11:47:50.3765478' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'a5583587-b32e-41d9-b9b0-51c544d30c90', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Trình phê duyệt', N'', CAST(N'2026-11-16T11:47:57.5976617' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'9af93140-aee0-45e2-93c0-52f0a56834b0', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'Phê duyệt', N'', CAST(N'2026-11-16T11:47:58.4112430' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'7fd25628-c92b-49d2-b8da-5477ddb2f981', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Tải phiên bản tệp', N'Phiên bản 2', CAST(N'2026-11-16T11:47:25.1567540' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'53b1a78c-4f3d-4266-996f-559debae3d62', N'290aa4f6-e435-4144-b68c-509e89a76aa9', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-01T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'e5a3c5a6-e201-428f-90a5-55e08f62bfe7', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 2', CAST(N'2026-11-17T14:23:27.1031428' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'28a1f6a1-c38b-434d-a6a4-56270d415bf1', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Từ chối gia hạn', N'Chưa đủ căn cứ', CAST(N'2026-11-16T10:05:08.3330803' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'78aaad19-a264-4710-b79f-56cd83df964c', N'6d50b5f6-9570-4bd7-ada3-0a6f7928237f', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-28T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'1c1676f2-3622-49ea-9f7b-56f69f1e1916', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Xin gia hạn', N'Bổ sung căn cứ gia hạn', CAST(N'2026-11-17T14:23:19.4045477' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'2beed6d5-a3e0-4720-94e6-57d48fd4bc96', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Yêu cầu bổ sung', N'Bổ sung số liệu còn thiếu', CAST(N'2026-11-17T14:23:31.8099189' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'03af4fef-7d37-4f49-a906-58c9db754b15', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tiếp nhận công việc', N'', CAST(N'2026-11-16T11:47:30.4875497' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'fb28174b-c17d-4332-bbab-5ab7c7595355', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Nộp kết quả', N'Kết quả lần đầu', CAST(N'2026-11-16T10:05:20.6959897' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'2050dd2f-9047-415d-b680-5cdf9a3ffe55', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Phê duyệt', N'', CAST(N'2026-11-17T14:24:37.7731324' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'42282ea0-3642-4d43-aabd-5eb01b9bfbfc', N'd1bcd859-77cd-418f-9a01-acc15c12c251', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-13T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'aeb483eb-b452-4d02-a468-641dd03b0df2', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Duyệt gia hạn', N'Đồng ý thời hạn mới', CAST(N'2026-11-16T11:47:33.1384174' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'b1708e32-0404-4e83-8832-64dee802cd3d', N'e59f5d1a-163e-4b8d-84b6-cf4c6a425632', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Tải phiên bản tệp', N'Phiên bản 2', CAST(N'2026-11-16T10:07:04.1776751' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'bc679964-ea07-4d49-83b5-675aebe43fa3', N'f42fb257-172d-4849-949a-dedb0c7af46c', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-25T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'0b1ea0f3-000d-4623-a55b-68883df69146', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Ghi nhận tiếp nhận', N'', CAST(N'2026-11-17T14:24:56.6689273' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'7e81c833-b7f1-48b7-a4d9-69b42f3279fb', N'a0f1a0b9-fcc9-4a47-8cc8-d8ff4ad15d5e', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-07T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'55881ec0-ccd3-428a-a87e-6a008edffdcc', N'e59f5d1a-163e-4b8d-84b6-cf4c6a425632', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Tạo bản nháp', N'', CAST(N'2026-11-16T10:07:01.8287358' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'61247135-e36f-428b-8184-6a6276b7b8d2', N'19afa379-ef9d-488c-8b11-b185a04193cd', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-27T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'b1b1f001-0690-4e83-9c00-6eb7623a1ec6', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Ghi nhận tiếp nhận', N'', CAST(N'2026-11-16T11:48:00.1604787' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'626990a1-0665-423b-8ad1-6f340b71a490', N'7aba27c5-71ef-4fe7-8a3f-ae76ab361d4e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-13T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'444d597c-7094-4b54-baa2-6fb24cdd3eca', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Tạo bản nháp', N'', CAST(N'2026-11-17T14:22:50.0716417' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'cec1f398-632b-470d-a367-741db19b6293', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Tạo bản nháp', N'', CAST(N'2026-11-16T11:47:23.1269624' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'575b37dd-4ec8-48e2-90eb-7423fd7168eb', N'e8345d6f-2fa3-45de-8528-dcd31de68686', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-28T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'd02094d1-77dd-4bce-b072-76bed679858b', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Nộp kết quả', N'Kết quả lần đầu', CAST(N'2026-11-16T11:47:35.0888788' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'6c9ce391-95b4-4edc-8762-7c8803a6bc9f', N'1fa6b1d9-a6a8-495f-a666-464f18592b6f', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-11T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'72137e00-d5ad-4b7d-b806-7e071055b748', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Lưu trữ', N'', CAST(N'2026-11-17T14:24:58.2472342' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'9d4973e3-72f3-4c71-97d0-7f9117c39951', N'bbd92715-df3a-41a0-a4a7-e94c2f95d0a4', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'43e21a19-bcf5-44f8-bb06-7fc629650b58', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Yêu cầu chỉnh sửa', N'Bổ sung phương án thực hiện', CAST(N'2026-11-16T11:47:52.9569505' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'2c207bb0-fd9c-4933-8687-80579755e941', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Lưu trữ', N'', CAST(N'2026-11-16T10:05:31.0938431' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'ce54e206-c244-437f-ab17-80b2653286a5', N'a82324f0-d67c-459f-ab66-b3724ab6884b', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-26T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'96b07548-350d-49d0-ad12-8242d1bfe6f8', N'8c1b4037-6dbd-47ff-b69d-34b8866feefa', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-18T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'371cb86e-663b-4fa2-916f-8340e2001f71', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Thêm nơi nhận', N'Đơn vị nhận bên ngoài giả lập', CAST(N'2026-11-16T11:47:46.7249279' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'0e6a4386-e678-432f-a8e6-849813fabfa5', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Trình phê duyệt', N'', CAST(N'2026-11-17T14:24:17.6250578' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'7a4c043c-fd05-455b-806c-84cb557d88a6', N'5ee9b41b-3a77-4984-ba4b-7b071839081d', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-30T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'09416a4c-0341-49b0-85e7-859854d5b237', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tiếp nhận công việc', N'', CAST(N'2026-11-17T14:23:11.6339189' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'1bea7314-ed91-4da3-b02a-866f2d4860b7', N'6eff97ae-bd8f-4413-ab4b-f5fcc1d3e6d1', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-20T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'923eda69-b528-4dfe-bc1c-87683e4bd399', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Nộp kết quả', N'Đã bổ sung đủ số liệu', CAST(N'2026-11-16T11:47:36.2478726' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'60fcdedc-6f41-4f4c-8369-878632d3964c', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Yêu cầu chỉnh sửa', N'Bổ sung phương án thực hiện', CAST(N'2026-11-17T14:24:30.0228496' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'f851ca88-6f84-4449-ac1b-887516f411eb', N'11aa6a5c-0ecf-43b0-b4ba-0b0156ea9479', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-02T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'fc3309e0-eddc-4c18-8e2c-8a6bfe9bc1eb', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Ghi nhận đã gửi', N'', CAST(N'2026-11-16T10:06:31.9009715' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'ab6a195b-59fa-40c3-8fa4-8a7b22d47391', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Đăng ký vào sổ', N'', CAST(N'2026-11-16T10:04:55.0569132' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'4b3d1a1b-eba3-4235-9c2e-8c3fdf901847', N'6c975ea1-89d4-420a-85d8-0385d5ef486a', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-24T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'4e88365b-9463-4020-9378-8df1378deb2d', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'Mở lại hồ sơ', N'Kiểm tra giữ nguyên trạng thái thu hồi', CAST(N'2026-11-17T14:25:04.6525313' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'fb9abda8-4156-41a4-8465-8e08f536f67a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 2', CAST(N'2026-11-17T14:24:07.1517353' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'13e4fcaf-1731-4dad-bfa2-9016ed584efc', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Phân công xử lý', N'Chủ trì nghiệm thu giao diện', CAST(N'2026-11-16T11:47:28.8999725' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'702c099c-f534-4448-8dfb-91bc7a007f8e', N'61620f60-2f9f-4018-8645-4e9e6c493279', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-05T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'1b478560-aebd-4995-8137-923d6b86b38f', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'Phê duyệt', N'', CAST(N'2026-11-17T14:24:47.3877905' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'5090b29c-9900-4a33-98e2-92e6cb5e7db2', N'dd39d58c-d9d7-490b-835f-7ea5d7f799e2', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'0d2cab6f-5785-4a92-ac83-94992dce86a6', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Duyệt gia hạn', N'Đồng ý thời hạn mới', CAST(N'2026-11-16T10:05:13.1675586' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'1928a3fb-4b7f-414b-9950-94ad0ca11bb5', N'e59f5d1a-163e-4b8d-84b6-cf4c6a425632', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Cập nhật phiên bản', N'', CAST(N'2026-11-16T10:07:08.4991369' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'dea4c107-5e92-4a67-907c-96045e8f0748', N'88886880-ea08-43f4-b9ec-4e0ec3f6f85a', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-18T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'fc98671b-70ab-4763-845b-96ac2937c71f', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Lưu trữ', N'', CAST(N'2026-11-16T11:48:03.5195797' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'72fefb5d-fb18-478a-82e8-97544dc7e63b', N'0147faaa-5318-4985-b272-cdbdadbd7826', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-17T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'612140e8-084c-4591-b4d5-9a8dd895aeec', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Trình phê duyệt', N'', CAST(N'2026-11-16T11:47:55.4493856' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'2c0d65e6-73ca-4595-b47f-9b69044be76e', N'b6e35e81-c6a2-4e62-b3da-47ae9e28df1f', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-14T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'958f2d8a-1f16-42ed-93eb-9d057af5aae7', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Thu hồi', N'Thu hồi tài liệu giả lập trong nghiệm thu', CAST(N'2026-11-17T14:25:01.2302696' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'16d4f5a9-59b4-45be-a577-9fde74e62b16', N'238a66df-7577-407b-910d-2712d1fd82c1', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Tải phiên bản tệp', N'Phiên bản 2', CAST(N'2026-11-16T11:48:19.1529757' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'31fe9601-f0a2-4176-b29d-a171e26e31e4', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Phê duyệt', N'', CAST(N'2026-11-16T10:06:26.2198332' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'308ee3f1-3ec0-4558-a8dc-a196026daf11', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Lưu trữ', N'', CAST(N'2026-11-16T11:48:01.7847217' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'fa20b1ca-0146-40f1-b8f3-a2fdc43aa17e', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Ghi nhận đã gửi', N'', CAST(N'2026-11-16T10:06:34.5961963' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'1341c333-1fb7-4737-8a07-a3bfdb265892', N'71fa4f66-8647-4cf9-ae2c-7c8bee612f36', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-03T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'88836879-9f22-44d3-bb82-a5556a144eb2', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'Phê duyệt', N'', CAST(N'2026-11-17T14:24:40.0927157' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'349e97a5-cf97-49b7-b329-a85148dcd66a', N'c2f434fd-7732-4739-9852-330a2c933d6a', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-01T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'2d459a0b-8f4b-448d-a6ef-a998e1784652', N'4ee0a6c8-b408-48a4-96bb-afe8015d0df4', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-10T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'a0ebd92e-ede3-4007-981d-aa491a7d7955', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 4', CAST(N'2026-11-16T10:06:04.1839538' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'bd6e1113-3b58-4090-9a73-aa6013a8b45d', N'2fa8d912-8b99-4e9b-8451-cd0ab744e315', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-13T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'93553a2c-fe61-4847-9a4e-aa6cfd3fecbb', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Nộp kết quả', N'Đã bổ sung đủ số liệu', CAST(N'2026-11-17T14:23:35.7439091' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'3e9c7fde-5f97-4765-af83-ad405f2c9088', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'Mở lại hồ sơ', N'Kiểm tra giữ nguyên trạng thái thu hồi', CAST(N'2026-11-16T10:06:45.4102138' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'ad03ad71-017f-4ee3-acff-ade25e5ff19d', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Cấp số và phát hành', N'', CAST(N'2026-11-16T11:47:59.0108050' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'7a40872b-d69b-4bf6-af58-ae5a80198b9c', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Cập nhật phiên bản', N'', CAST(N'2026-11-16T10:06:12.1282213' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'57800090-ab2d-4db8-8b3d-ae6595d43b1f', N'44efe2b5-67a1-4fe4-9f73-5e24df9b3906', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-04T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'8a23e356-6684-4970-ac20-b17762135330', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Lưu trữ', N'', CAST(N'2026-11-17T14:23:41.8751496' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'7a3f2e05-59fe-41ea-9455-b19329b7c515', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Phê duyệt', N'', CAST(N'2026-11-16T11:47:55.8694684' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'0792d691-1247-469a-8281-b3100117bd83', N'7e5ae459-d2ae-4500-836f-0b9f7de643a3', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-09T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'28ffad27-8ee1-46c2-b7f9-b3bf788f1d58', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'Mở lại hồ sơ', N'Mở lại bản thử để kiểm tra thu hồi', CAST(N'2026-11-16T10:06:39.8132212' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'22d411e9-c754-4b77-9969-b61c8aa52e16', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Xin gia hạn', N'Cần thêm thời gian đối chiếu', CAST(N'2026-11-16T10:05:05.1893517' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'0f8f33fb-348a-46ec-b51f-b61e2c75d18f', N'4fd406bd-f820-4f16-9cc5-6de0693b970b', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-05T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'8f2d43bb-c4fe-4174-9a08-b99af69912d4', N'5b19116e-25ac-4778-8067-c138f5c8eb0b', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-24T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'73ac047e-50a5-488a-aced-b99dd46f382f', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Trình phê duyệt', N'', CAST(N'2026-11-17T14:24:36.2628508' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'23c2404e-4aca-4ea7-bf81-bb36214fcd7a', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Xác nhận kết quả', N'', CAST(N'2026-11-17T14:23:38.6799667' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'021031d4-ae1a-42f5-9765-bb80e7111ca4', N'5a9707aa-7530-497e-8880-9f0e140539c1', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-14T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'0b48270d-0b74-4c78-8bdb-bd8da3e940f8', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Lưu trữ', N'', CAST(N'2026-11-16T10:06:47.2516127' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'07cc12c8-b3ec-4211-babc-bdd8fb9289f6', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Nộp kết quả', N'Kết quả lần đầu', CAST(N'2026-11-17T14:23:28.8797186' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'a6ee8431-8a02-4b78-bce1-c015c3e36e65', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 6', CAST(N'2026-11-17T14:24:34.7654994' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'ed3b5c14-be20-43d1-90a9-c05b29963b4d', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tạo bản nháp', N'', CAST(N'2026-11-16T10:05:43.2618622' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'b74f9772-6505-488e-9e24-c0ed93ab1021', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Cập nhật tiến độ', N'Đã rà soát 60%', CAST(N'2026-11-16T11:47:33.7839079' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'ad5e431f-c498-4e00-885c-c23a2c24aeb5', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Ghi nhận tiếp nhận', N'', CAST(N'2026-11-17T14:24:53.7490310' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'eb7e2b34-99b8-4f0e-92ca-c2c1cbca6267', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Từ chối', N'Từ chối bản thử để nghiệm thu nhánh nghiệp vụ', CAST(N'2026-11-17T14:24:21.2333972' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'0949af86-be7b-4bdb-8956-c44c0a2fb7b6', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 4', CAST(N'2026-11-16T11:47:51.9123551' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'c59b6e91-7259-4c53-8cf2-c587e2934df5', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Thêm nơi nhận', N'Người nhận nội bộ giả lập', CAST(N'2026-11-16T10:05:51.2874075' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'6012932a-6c19-42d7-a35a-c86e436ed902', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Ghi nhận tiếp nhận', N'', CAST(N'2026-11-16T10:06:33.0154486' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'2d8f2a0f-9b25-4e31-8600-c8a558dd6f71', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Ghi nhận tiếp nhận', N'', CAST(N'2026-11-16T10:06:35.9141613' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'25efc63e-5f45-43ce-a8c8-c8c174e3aeb4', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'Mở lại hồ sơ', N'Kiểm tra giữ nguyên trạng thái thu hồi', CAST(N'2026-11-16T11:48:04.0734062' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'4ef12232-ffd5-492a-9ed7-c8e12f3154da', N'c2d0cd67-185b-4f43-b40c-454c31d68475', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-23T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'6eb884a0-dd40-4438-8b9e-cac2168320ba', N'89cb0f7f-2f93-4f17-9e88-fb3ead19ee43', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-29T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'328a7d3c-9596-4926-bb37-cb68595533d4', N'359871b8-64fb-4fc5-95d6-be2fb32a4172', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-16T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'b0d111d7-c4e5-4020-9139-cc16067b3f4d', N'a6214459-6807-4e0b-aa1a-943cdad69c8d', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-10T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'64e8bece-01e0-4d24-8208-cc71d8401604', N'dea44cf1-00ce-4584-a1f5-75db895f2e5f', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-22T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'131aa37d-5e1e-4a57-8d91-ce14d0d0e441', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Tạo bản nháp', N'', CAST(N'2026-11-16T10:04:51.3152409' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'edcb051a-b6d6-4b2f-bb08-cf4fad8aefd9', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Thêm nơi nhận', N'Người nhận nội bộ giả lập', CAST(N'2026-11-16T11:47:48.3714566' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'c4251e3b-2953-46e5-8534-d0b5afdb05dd', N'685623f0-92c3-4bb9-82d5-107dee29b8df', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-15T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'b47fb381-05c5-4705-bf8b-d2b44c43b0d1', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Ghi nhận đã gửi', N'', CAST(N'2026-11-16T11:48:00.7366069' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'38e6dfef-4bf1-4296-b04a-d425ee871325', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Từ chối gia hạn', N'Chưa đủ căn cứ', CAST(N'2026-11-17T14:23:17.0087349' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'84d2810a-db9a-49eb-a247-d552dd1852a3', N'da7ae49d-5dcd-4446-bce7-165612182d23', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-23T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'd3184906-29f4-46f5-852c-d7f565f9a10b', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Phân công xử lý', N'Chủ trì nghiệm thu giao diện', CAST(N'2026-11-17T14:23:05.1662279' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'03b3b49a-5052-456e-9d89-d80b0d66fcd3', N'84360cd2-696a-4ed2-ba64-c518d2e9006b', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-19T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'b33540b4-ee7f-4197-a27a-d8efa281c38f', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Thêm nơi nhận', N'Người nhận nội bộ giả lập', CAST(N'2026-11-17T14:24:14.5849474' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'74a59b4f-852c-4bde-97d6-da03e3a6dc88', N'c786a280-ec4d-4557-b7e3-6affa67590ee', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-11T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'f72083a5-07bb-490f-8449-dc0398d3fe9f', N'84e8bffb-7a38-4f1c-8ac8-64a361353981', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-29T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'7d2c3b89-9b3c-465e-bf43-de82ea97e6ba', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'Phê duyệt', N'', CAST(N'2026-11-16T10:06:28.3738423' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'c1fc1ce5-6e2f-4a03-95ea-dfe40cbe8981', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 6', CAST(N'2026-11-16T11:47:54.8454199' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'b0bb7029-ad36-412f-a538-e04a3908dbd7', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Ghi nhận đã gửi', N'', CAST(N'2026-11-17T14:24:55.5787049' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'7bcda768-a21f-43b7-9291-e09527a5d54c', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'Mở lại hồ sơ', N'Mở lại bản thử để kiểm tra thu hồi', CAST(N'2026-11-17T14:24:59.5502567' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'2362cd36-1b21-466b-b917-e0ee865e2966', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 7', CAST(N'2026-11-16T11:47:57.0265837' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'2b84b8bd-2f5b-4fc6-9a1b-e0f08fc83fc0', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Yêu cầu bổ sung', N'Bổ sung số liệu còn thiếu', CAST(N'2026-11-16T10:05:23.3165797' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'afdaf117-43aa-4cc2-89e3-e13be0d97e00', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Đăng ký vào sổ', N'', CAST(N'2026-11-16T11:47:27.1274636' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'f766b254-5d2f-4f47-a8c7-e1d989c9b88c', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tạo bản nháp', N'', CAST(N'2026-11-16T11:47:44.9055568' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'd7f24554-ed84-447c-b4d6-e20ac23634b1', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Cấp số và phát hành', N'', CAST(N'2026-11-16T10:06:30.0198199' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'70cbad59-d321-4bc7-b280-e22b4413f5be', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Yêu cầu chỉnh sửa', N'Bổ sung phương án thực hiện', CAST(N'2026-11-16T10:06:08.3050121' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'8f103f4e-6e12-4230-8ca0-e3ae173dbb95', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Lưu trữ', N'', CAST(N'2026-11-16T10:06:37.5093835' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'6a3c2245-ce7c-4960-9186-e4e5c182c25a', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Lưu trữ', N'', CAST(N'2026-11-16T11:47:37.4384817' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'e8368eca-1cb0-409a-81c2-e6a6886b3bef', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Cập nhật tiến độ', N'Đã rà soát 60%', CAST(N'2026-11-17T14:23:24.7929613' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'e0b73276-bb69-4220-9138-e6ee951b1ad9', N'92d76ff2-f29f-430a-8bd5-aac95b189019', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-09-20T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'73572aac-e8f2-4fce-8d9e-e84d2e2dde3d', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Nộp kết quả', N'Đã bổ sung đủ số liệu', CAST(N'2026-11-16T10:05:26.3176850' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'4ec0e5de-eb53-466c-b976-e9b193955b05', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Trình phê duyệt', N'', CAST(N'2026-11-17T14:24:28.0158652' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'04920a91-39b5-4003-8949-ea8e9b2cc8cb', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Trình phê duyệt', N'', CAST(N'2026-11-16T11:47:49.0889843' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'29518b75-7126-45d5-8f2c-ec293add33aa', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Phê duyệt', N'', CAST(N'2026-11-16T10:06:17.7557722' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'efdba1ff-70d5-400d-91de-ed6527aeccb7', N'50b3f770-e46e-4356-8a2b-a8228d062181', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-16T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'107bdf0b-9869-44e6-8ab9-ef865505f5d1', N'8fe5067b-b327-4270-bbb9-443862da894e', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-10-21T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'a357f0e4-dbf4-49b9-a89f-f55d0292008b', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tải phiên bản tệp', N'Phiên bản 7', CAST(N'2026-11-16T10:06:21.8619345' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'50dd55c0-4a57-4753-b3d5-f70594dbbb91', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Tạo bản nháp', N'', CAST(N'2026-11-17T14:24:03.2082596' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'b582d253-179f-46b6-82df-fd74f96542a1', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Cập nhật phiên bản', N'', CAST(N'2026-11-16T10:06:02.3303587' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'e5608d5f-5147-454e-acb9-ff37350ad957', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'Thêm nơi nhận', N'Đơn vị nhận bên ngoài giả lập', CAST(N'2026-11-17T14:24:10.2746030' AS DateTime2))
GO
INSERT [dbo].[DocumentHistory] ([Id], [DocumentId], [ActorId], [Action], [Note], [CreatedUtc]) VALUES (N'6b7cb17b-daa0-4a28-90c6-ff724c56d1a5', N'c1b8254a-e3ea-4a33-8f12-2b95d906aa41', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'Khởi tạo dữ liệu minh họa', N'Lịch sử seed, không phải hoạt động thật', CAST(N'2026-11-12T10:04:26.2525539' AS DateTime2))
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'e595246d-df5d-4ca7-b04d-0211ceadbec9', N'dd39d58c-d9d7-490b-835f-7ea5d7f799e2', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'16e9d667-8465-4d2a-b9c4-0723a0ba179b', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Đơn vị nhận bên ngoài giả lập', NULL, CAST(N'2026-11-16T10:06:31.9009681' AS DateTime2), CAST(N'2026-11-16T10:06:33.0152648' AS DateTime2))
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'c20c1157-0658-4c55-b3b2-08adc615840b', N'92d76ff2-f29f-430a-8bd5-aac95b189019', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'a8efa930-00f8-45a7-8f9a-0ff75cd6d203', N'61620f60-2f9f-4018-8645-4e9e6c493279', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'5aa2f6a5-c786-4445-8988-11e1834ee90f', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Người nhận nội bộ giả lập', N'e3dc7b49-0d39-4ae6-882d-58a04932cccf', CAST(N'2026-11-16T10:06:34.5961944' AS DateTime2), CAST(N'2026-11-16T10:06:35.9141594' AS DateTime2))
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'52d59965-68eb-466c-92da-13fe021d7d44', N'34369aab-719e-45db-a593-d4329bebbc2f', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'6abf1488-995a-4b17-9d8d-145e0e4eace9', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Đơn vị nhận bên ngoài giả lập', NULL, CAST(N'2026-11-17T14:24:50.9103931' AS DateTime2), CAST(N'2026-11-17T14:24:53.7488307' AS DateTime2))
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'6e054b86-b7f5-429f-b0ca-16121c3f5f65', N'26879224-5e4d-4f46-85d8-f54b01129011', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'7fbda5ac-7224-4b44-a958-164254552a7b', N'83b2e262-2644-45cd-8cf8-416ec7da8452', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'0081f2e6-28b8-40b4-bd66-16c239ea10dc', N'6c975ea1-89d4-420a-85d8-0385d5ef486a', N'Đơn vị đối tác (giả lập)', NULL, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'e93697cd-74f5-4afa-941f-1f6744df2877', N'1c642f3c-f00c-42ab-b028-3f3822ad5e66', N'Đơn vị đối tác (giả lập)', NULL, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'68168acb-626d-4421-a665-26f47f974149', N'da7ae49d-5dcd-4446-bce7-165612182d23', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'ff1c994b-7f0b-4b70-8f9c-2b385db1bd91', N'5ab78362-d88a-481a-8b86-bb544db21ae0', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'cc0503eb-bccd-4996-88c2-2e3e233f95ad', N'11aa6a5c-0ecf-43b0-b4ba-0b0156ea9479', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'3ec134de-fa81-4534-87f2-321e816ffa43', N'0147faaa-5318-4985-b272-cdbdadbd7826', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'4d5c3e6a-abb1-4552-9691-3bce26639176', N'b6e35e81-c6a2-4e62-b3da-47ae9e28df1f', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'dd24ce64-aaed-478b-a995-4162c4923ae3', N'359871b8-64fb-4fc5-95d6-be2fb32a4172', N'Đơn vị đối tác (giả lập)', NULL, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'd489cc0a-2f7d-4ee7-8dea-444400aed6e5', N'ce5d06bb-71d3-4020-83aa-2ad6b5689c6d', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'd1b8c3c8-4508-4565-95f6-44e46b1232cc', N'31609982-5c50-4784-9406-9fde542e3500', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'cdaacc01-eee5-4c67-9bbe-589f2c404ed1', N'81a77bdb-f751-4257-90e1-b8d8886c363f', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'e9ff3438-bb8c-4ae3-a530-7d9dd6adcbf6', N'ef9d8d7b-9045-41d9-b133-5365cab854ab', N'Đơn vị đối tác (giả lập)', NULL, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'bec13244-b064-4cdb-8d8b-80bd540e9d82', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Người nhận nội bộ giả lập', N'e3dc7b49-0d39-4ae6-882d-58a04932cccf', CAST(N'2026-11-16T11:47:59.7240366' AS DateTime2), CAST(N'2026-11-16T11:48:00.1603458' AS DateTime2))
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'827b13dd-369d-4785-a219-83791873c7b2', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Đơn vị nhận bên ngoài giả lập', NULL, CAST(N'2026-11-16T11:48:00.7366051' AS DateTime2), CAST(N'2026-11-16T11:48:01.1285361' AS DateTime2))
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'4817ad3f-5202-4c6d-8955-932c99d5150e', N'e816bc12-d4a3-4872-9ae7-c4d2a7039386', N'Đơn vị đối tác (giả lập)', NULL, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'fc51bd30-0cd9-4c62-a2ed-9bb5aabd5864', N'89cb0f7f-2f93-4f17-9e88-fb3ead19ee43', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'39e303d7-ffef-44fc-ae58-a9f63c145984', N'5d172b79-2b76-4ba4-9d9b-84425c04f0da', N'Đơn vị đối tác (giả lập)', NULL, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'4271614e-20b1-49c7-a6d6-b0b8262a9290', N'88886880-ea08-43f4-b9ec-4e0ec3f6f85a', N'Đơn vị đối tác (giả lập)', NULL, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'a6674b94-b84e-46ac-b1f4-c7da1c518d3e', N'7aba27c5-71ef-4fe7-8a3f-ae76ab361d4e', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'68233c30-2652-4e02-b369-c93830b26709', N'2fa8d912-8b99-4e9b-8451-cd0ab744e315', N'Đơn vị đối tác (giả lập)', NULL, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'b07c757e-7aac-4ca1-8556-c9aa720ea851', N'290aa4f6-e435-4144-b68c-509e89a76aa9', N'Đơn vị đối tác (giả lập)', NULL, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'a606380e-bcb8-446f-bc4d-ca048f86491b', N'c1b8254a-e3ea-4a33-8f12-2b95d906aa41', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'5adcf98f-cefc-443e-b3e8-d431fdd1483c', N'24a9bca5-ca3f-401c-8828-f3cf9fc5fc4c', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'c8e98594-2ceb-4dfa-b826-d98f968663cc', N'a82324f0-d67c-459f-ab66-b3724ab6884b', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'2d4aed1f-9650-4c6e-94f4-eccfce2aa14d', N'e8345d6f-2fa3-45de-8528-dcd31de68686', N'Đơn vị đối tác (giả lập)', NULL, NULL, NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'bba38bbb-50a8-4e52-8167-f9b2f2bfd6b6', N'84360cd2-696a-4ed2-ba64-c518d2e9006b', N'Đơn vị đối tác (giả lập)', NULL, CAST(N'2026-11-15T10:04:26.2525539' AS DateTime2), NULL)
GO
INSERT [dbo].[DocumentRecipient] ([Id], [DocumentId], [Name], [UserId], [SentUtc], [ReceivedUtc]) VALUES (N'c4f234f9-5b44-4033-9bed-fe7499b81c1f', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Người nhận nội bộ giả lập', N'e3dc7b49-0d39-4ae6-882d-58a04932cccf', CAST(N'2026-11-17T14:24:55.5787021' AS DateTime2), CAST(N'2026-11-17T14:24:56.6689244' AS DateTime2))
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'13aaf138-6917-4fcc-90d0-0021e497e14b', N'2e2b8495-2982-40c5-8a12-fe023102161e', 3, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-c373890f', N'Nội dung điều chỉnh: changes', CAST(N'2026-11-16T10:06:02.3303543' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'c73b35f8-f5e4-43d0-a824-005c2bea9f43', N'c2d0cd67-185b-4f43-b40c-454c31d68475', 1, N'Kế hoạch tập huấn chuyển đổi số — đợt 25', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5477107' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'3534f448-5b27-4ac1-9a0b-01da75c22abd', N'71fa4f66-8647-4cf9-ae2c-7c8bee612f36', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 14', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5436958' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'be334e16-b68e-47dc-baca-06a8ce9dd5aa', N'88886880-ea08-43f4-b9ec-4e0ec3f6f85a', 1, N'Kế hoạch tập huấn chuyển đổi số — đợt 60', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6228668' AS DateTime2), N'd3ef2596-38fb-4b23-a147-2f21185746f4')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'a1e72a37-1b91-42cf-b911-0c157491aff4', N'86c91a3b-e090-4dd9-b833-8e83f9454489', 1, N'Kế hoạch tập huấn chuyển đổi số — đợt 39', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5525819' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'b15269ba-4168-450d-ab2c-0cf4d7dc15f7', N'84360cd2-696a-4ed2-ba64-c518d2e9006b', 1, N'Thông báo rà soát cơ sở vật chất — đợt 59', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6225291' AS DateTime2), N'0852cedb-c530-4326-943a-43dec8c0a7fa')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'fc229ffd-f9e8-4b22-84b4-14978ad52f36', N'238a66df-7577-407b-910d-2712d1fd82c1', 2, N'Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. NTU-BROWSER-2026-11-16-f54bb14f', N'', CAST(N'2026-11-16T11:48:19.1528564' AS DateTime2), N'c0150f53-3364-4940-8244-f8d71f16385a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'760384c8-83eb-48c0-9a74-15902b9af5e8', N'4bfb1c48-e452-4509-8201-d3282c88036a', 1, N'Nghiệm thu giao diện công văn đến · NTU-BROWSER-2026-11-16-f54bb14f', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', CAST(N'2026-11-16T11:47:22.8924533' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'39a59815-b58e-4761-a414-1665d9a950b7', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', 2, N'Nghiệm thu giao diện công văn đến · NTU-BROWSER-2026-11-16-c373890f', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', CAST(N'2026-11-16T10:04:53.1122068' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'36670a12-88f2-4fb0-a2fd-1bc2bb06bdb1', N'8fe5067b-b327-4270-bbb9-443862da894e', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 27', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5484410' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'f87c9990-1677-4960-89ec-2283eea3c62b', N'238a66df-7577-407b-910d-2712d1fd82c1', 1, N'Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. NTU-BROWSER-2026-11-16-f54bb14f', N'', CAST(N'2026-11-16T11:48:18.0256826' AS DateTime2), N'c0150f53-3364-4940-8244-f8d71f16385a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'120e1184-645c-4a76-9f41-22e6bf01a1b1', N'4c527edd-5fbf-4fe5-b396-c4ef25af56fb', 1, N'Thông báo rà soát cơ sở vật chất — đợt 31', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5497893' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'e373b825-bd81-4bb8-8ef0-230b116fe12e', N'26879224-5e4d-4f46-85d8-f54b01129011', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 63', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6251617' AS DateTime2), N'0852cedb-c530-4326-943a-43dec8c0a7fa')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'7ce7e820-1924-4410-8d7b-257578ccf6dd', N'd210176d-bc4c-40db-8035-d75529bd55d9', 1, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 29', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5492202' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'14e2473c-9b8a-4d01-9523-270467991506', N'41440d21-c164-497d-9b3c-cd1cc2d5bbc2', 1, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 09', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5408654' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'bd6e6cf5-2bae-4999-828d-27cfa92e2c02', N'a82324f0-d67c-459f-ab66-b3724ab6884b', 1, N'Thông báo rà soát cơ sở vật chất — đợt 52', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6201734' AS DateTime2), N'd3ef2596-38fb-4b23-a147-2f21185746f4')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'0695cfd7-e6bd-4deb-a2d8-2a98c0a51131', N'6d50b5f6-9570-4bd7-ada3-0a6f7928237f', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 20', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5459233' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'a2565a92-8da7-4b83-989d-2b5f2ec7ca80', N'8c1b4037-6dbd-47ff-b69d-34b8866feefa', 1, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 30', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5495000' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'59a8b891-cc4d-4f49-b0ba-33d98fceec5b', N'e816bc12-d4a3-4872-9ae7-c4d2a7039386', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 42', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6164722' AS DateTime2), N'5272e51b-abf9-4b8d-941b-9edf70b26b8d')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'9db3ec5a-fb7e-4c95-a20f-3415f1e7b8f6', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 2, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-17-c397dfc2', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', CAST(N'2026-11-17T14:24:07.1516088' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'fe55db02-fc50-4932-ac49-3a6ef9274f3a', N'a0f1a0b9-fcc9-4a47-8cc8-d8ff4ad15d5e', 1, N'Thông báo rà soát cơ sở vật chất — đợt 10', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5415944' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'645b870c-e8cd-4312-97b4-3c42a93d6b45', N'1067d1b0-885d-4cc3-9416-a98a5be2af20', 1, N'Thông báo rà soát cơ sở vật chất — đợt 17', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5446983' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'3e0eed33-b2d7-4251-9967-3ed6e1722ffe', N'61620f60-2f9f-4018-8645-4e9e6c493279', 1, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 43', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6170030' AS DateTime2), N'0852cedb-c530-4326-943a-43dec8c0a7fa')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'892dc0f5-fed9-4e64-a3fc-42fbb5989ff8', N'a6214459-6807-4e0b-aa1a-943cdad69c8d', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 07', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5273054' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'1be7c5ab-ea9f-4645-9bea-48459a3d70cf', N'3406dfe2-4ddf-4706-8b08-78ce9b9ea738', 1, N'Thông báo rà soát cơ sở vật chất — đợt 03', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.4662182' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'720de9f9-1d3c-4384-b8bf-4bf606642bb7', N'eb8da295-23d8-4575-a59a-93de099cbce2', 1, N'Nghiệm thu giao diện công văn đến · NTU-BROWSER-2026-11-17-c397dfc2', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', CAST(N'2026-11-17T14:22:49.1325267' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'04d185a4-dd45-4bae-b929-4ee5554c676a', N'2e2b8495-2982-40c5-8a12-fe023102161e', 1, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-c373890f', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', CAST(N'2026-11-16T10:05:43.2615091' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'3f09764b-331b-4f6a-a681-500028fac7a8', N'83b2e262-2644-45cd-8cf8-416ec7da8452', 1, N'Thông báo rà soát cơ sở vật chất — đợt 45', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6176905' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'97106e97-d2bf-4b9a-8dbf-50f01bdd84ec', N'19afa379-ef9d-488c-8b11-b185a04193cd', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 21', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5463288' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'a4e25ab6-0c5c-4517-9760-53e17a491400', N'5ee9b41b-3a77-4984-ba4b-7b071839081d', 1, N'Kế hoạch tập huấn chuyển đổi số — đợt 18', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5450660' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'0d30f618-feae-4eaf-8b60-5467a884e816', N'5a9707aa-7530-497e-8880-9f0e140539c1', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 34', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5508663' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'8ac2a6e5-d5c3-4984-8eb1-54b885252776', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 3, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-17-c397dfc2', N'Nội dung điều chỉnh: changes', CAST(N'2026-11-17T14:24:24.5604279' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'576d4f4a-7dca-4054-81d4-55c14c199e1a', N'2e2b8495-2982-40c5-8a12-fe023102161e', 7, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-c373890f', N'Nội dung điều chỉnh: approve', CAST(N'2026-11-16T10:06:21.8618302' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'1e759a03-65f7-45e4-ba42-5641d7719a8c', N'e59f5d1a-163e-4b8d-84b6-cf4c6a425632', 3, N'Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. NTU-BROWSER-2026-11-16-c373890f', N'', CAST(N'2026-11-16T10:07:08.4991322' AS DateTime2), N'c0150f53-3364-4940-8244-f8d71f16385a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'0e777cdf-d978-44f5-9e51-56f8194a67b8', N'ce5d06bb-71d3-4020-83aa-2ad6b5689c6d', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 62', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6235923' AS DateTime2), N'5272e51b-abf9-4b8d-941b-9edf70b26b8d')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'667dc782-880c-44da-9d19-5d0d1ee5d1c0', N'b6e35e81-c6a2-4e62-b3da-47ae9e28df1f', 1, N'Báo cáo tổng kết hoạt động học kỳ — đợt 68', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6290205' AS DateTime2), N'd3ef2596-38fb-4b23-a147-2f21185746f4')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'70d301dc-f3d0-465e-8f93-5d54d7671435', N'685623f0-92c3-4bb9-82d5-107dee29b8df', 1, N'Báo cáo tổng kết hoạt động học kỳ — đợt 33', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5505069' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'3aa71ee3-83dc-4d8c-bed5-62be7f1d4527', N'2f64041e-621e-4d4b-a017-88c876c44794', 1, N'Kế hoạch tập huấn chuyển đổi số — đợt 32', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5501529' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'662b655d-3f7e-481c-a19b-64efa4284192', N'e67f04b8-66b1-4e0b-926e-e5182ca70a87', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 35', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5512225' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'295d92f3-53ad-459a-8275-677c28325fb1', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 7, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-17-c397dfc2', N'Nội dung điều chỉnh: approve', CAST(N'2026-11-17T14:24:41.7950974' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'b4a6255d-bc5c-47cf-99d2-68b3bf9a8312', N'290aa4f6-e435-4144-b68c-509e89a76aa9', 1, N'Báo cáo tổng kết hoạt động học kỳ — đợt 47', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6183906' AS DateTime2), N'0852cedb-c530-4326-943a-43dec8c0a7fa')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'4b4e6142-c03a-43b1-8832-6efde37293a6', N'c7348fdb-01b8-4660-afe7-1bd5a076fd98', 1, N'Kế hoạch tập huấn chuyển đổi số — đợt 11', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5422114' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'78013308-439f-4cb3-8b65-71072ecaa443', N'6c975ea1-89d4-420a-85d8-0385d5ef486a', 1, N'Báo cáo tổng kết hoạt động học kỳ — đợt 54', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6208541' AS DateTime2), N'5272e51b-abf9-4b8d-941b-9edf70b26b8d')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'3948e684-fb09-4e78-b8e2-71a4154c3b28', N'7c563de3-7df9-4f34-8378-87ef44d36895', 1, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 15', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5441049' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'9a067ae3-eda5-48ed-aced-71f9b8d2636b', N'359871b8-64fb-4fc5-95d6-be2fb32a4172', 1, N'Thông báo rà soát cơ sở vật chất — đợt 66', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6278132' AS DateTime2), N'5272e51b-abf9-4b8d-941b-9edf70b26b8d')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'71cdf96d-1910-4954-9be1-7535752e0fda', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 3, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-f54bb14f', N'Nội dung điều chỉnh: changes', CAST(N'2026-11-16T11:47:51.4959341' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'3374c880-fdc2-4fdd-87dd-7613f6577dbc', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', 1, N'Nghiệm thu giao diện công văn đến · NTU-BROWSER-2026-11-16-c373890f', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', CAST(N'2026-11-16T10:04:51.3133029' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'00a77e7f-7689-41f0-a2d8-7b20dd0d81d2', N'c1b8254a-e3ea-4a33-8f12-2b95d906aa41', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 70', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6298506' AS DateTime2), N'5272e51b-abf9-4b8d-941b-9edf70b26b8d')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'055e90ca-7f02-4397-bddc-7f5b9d438073', N'e59f5d1a-163e-4b8d-84b6-cf4c6a425632', 2, N'Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. NTU-BROWSER-2026-11-16-c373890f', N'', CAST(N'2026-11-16T10:07:04.1775643' AS DateTime2), N'c0150f53-3364-4940-8244-f8d71f16385a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'02d9a668-7c57-4ae7-a9bf-80ab7ede7f08', N'34369aab-719e-45db-a593-d4329bebbc2f', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 56', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6215281' AS DateTime2), N'd3ef2596-38fb-4b23-a147-2f21185746f4')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'2027400e-186f-4c54-8264-82da21353858', N'e59f5d1a-163e-4b8d-84b6-cf4c6a425632', 1, N'Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. NTU-BROWSER-2026-11-16-c373890f', N'', CAST(N'2026-11-16T10:07:01.8284410' AS DateTime2), N'c0150f53-3364-4940-8244-f8d71f16385a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'a0df0fce-b184-4b0a-951a-850e3e778a9d', N'530a479f-4894-4f33-bbb6-febc1a51ad30', 1, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 22', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5467484' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'6d38c9aa-bd7c-45b8-ad30-874a715175fd', N'ef9d8d7b-9045-41d9-b133-5365cab854ab', 1, N'Kế hoạch tập huấn chuyển đổi số — đợt 53', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6205132' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'66e11686-e156-4977-8feb-8ebaf4121def', N'e8345d6f-2fa3-45de-8528-dcd31de68686', 1, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 50', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6194707' AS DateTime2), N'5272e51b-abf9-4b8d-941b-9edf70b26b8d')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'cb0af50f-9350-4c4e-8cc4-90ac2107262a', N'5d172b79-2b76-4ba4-9d9b-84425c04f0da', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 41', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5538553' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'b235a4f3-e5cd-4d50-9b1c-97fd0781435b', N'4bfb1c48-e452-4509-8201-d3282c88036a', 2, N'Nghiệm thu giao diện công văn đến · NTU-BROWSER-2026-11-16-f54bb14f', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', CAST(N'2026-11-16T11:47:25.1129684' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'48515c69-b2f3-4c75-83ce-98df5cc6c302', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 2, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-f54bb14f', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', CAST(N'2026-11-16T11:47:45.2958066' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'5a9524ca-324b-42a3-a5eb-9c9227e8b0b4', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 1, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-17-c397dfc2', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', CAST(N'2026-11-17T14:24:03.1941777' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'1ddc5390-f5aa-4b08-a00a-9dd197d638ee', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 5, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-17-c397dfc2', N'Nội dung điều chỉnh: approve', CAST(N'2026-11-17T14:24:33.0648221' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'843678ed-5679-4436-b57d-9e1ed0eb4fe4', N'0147faaa-5318-4985-b272-cdbdadbd7826', 1, N'Báo cáo tổng kết hoạt động học kỳ — đợt 61', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6232651' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'ff0bdc64-fedd-43a7-a87d-a0c185043067', N'c3aa3717-c372-4047-bd67-834cbd08768b', 1, N'Báo cáo tổng kết hoạt động học kỳ — đợt 05', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5253499' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'3ea179ab-d792-4522-b895-a0ff73884752', N'72adf1c4-79e8-4072-943e-962f85bd68fc', 1, N'Báo cáo tổng kết hoạt động học kỳ — đợt 40', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5529549' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'1d3be8e6-28d5-4eab-bcdd-a3791350eea8', N'b1e2fd81-354a-41bd-9f8c-674cb73e1b32', 1, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 36', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5516230' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'28fdea69-26e3-4214-97a4-a54cbb3eed0b', N'da7ae49d-5dcd-4446-bce7-165612182d23', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 55', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6212285' AS DateTime2), N'0852cedb-c530-4326-943a-43dec8c0a7fa')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'23efd08f-1e52-4f7e-9da0-ab66cba60ec6', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 4, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-17-c397dfc2', N'Nội dung điều chỉnh: changes', CAST(N'2026-11-17T14:24:26.3718071' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'b8cb0574-32a1-4430-b9cc-acd360747355', N'5b19116e-25ac-4778-8067-c138f5c8eb0b', 1, N'Thông báo rà soát cơ sở vật chất — đợt 24', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5473324' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'0f00ee09-3619-4524-8319-affd89509ec5', N'1c642f3c-f00c-42ab-b028-3f3822ad5e66', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 48', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6187529' AS DateTime2), N'd3ef2596-38fb-4b23-a147-2f21185746f4')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'2e19cbcb-08a6-4111-a5db-b5b8f5275fa7', N'eb8da295-23d8-4575-a59a-93de099cbce2', 2, N'Nghiệm thu giao diện công văn đến · NTU-BROWSER-2026-11-17-c397dfc2', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', CAST(N'2026-11-17T14:22:56.4501865' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'e0e4bfe8-cdd1-4f04-ada5-b7e470f44364', N'50b3f770-e46e-4356-8a2b-a8228d062181', 1, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 01', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.2610962' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'6d34ef5c-da60-4fd2-9d20-b9a9bbc80a49', N'4fd406bd-f820-4f16-9cc5-6de0693b970b', 1, N'Báo cáo tổng kết hoạt động học kỳ — đợt 12', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5428803' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'6a262d26-590a-4f68-8c42-b9e03cf0e994', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', 6, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-17-c397dfc2', N'Nội dung điều chỉnh: approve', CAST(N'2026-11-17T14:24:34.7653880' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'7ece5093-739c-4069-87fc-bc06d1769847', N'44efe2b5-67a1-4fe4-9f73-5e24df9b3906', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 13', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5433192' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'b6f41a16-f144-47dc-a9fb-bf1dbe7bcbdc', N'dea44cf1-00ce-4584-a1f5-75db895f2e5f', 1, N'Báo cáo tổng kết hoạt động học kỳ — đợt 26', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5480781' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'ed0bf5e2-ddac-439f-ba3b-c0841a80c036', N'2e2b8495-2982-40c5-8a12-fe023102161e', 4, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-c373890f', N'Nội dung điều chỉnh: changes', CAST(N'2026-11-16T10:06:04.1838451' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'f83f838e-fa49-4061-b2df-c17622e7086c', N'89cb0f7f-2f93-4f17-9e88-fb3ead19ee43', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 49', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6191636' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'fe7f4e2f-d564-4431-b266-c6c22f228289', N'2e2b8495-2982-40c5-8a12-fe023102161e', 2, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-c373890f', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', CAST(N'2026-11-16T10:05:45.3837588' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'880a0e56-7cb5-44ba-aae0-cacd4e358967', N'84e8bffb-7a38-4f1c-8ac8-64a361353981', 1, N'Báo cáo tổng kết hoạt động học kỳ — đợt 19', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5454546' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'97601056-b859-4a86-97d6-cca344eb7aef', N'11aa6a5c-0ecf-43b0-b4ba-0b0156ea9479', 1, N'Kế hoạch tập huấn chuyển đổi số — đợt 46', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6180353' AS DateTime2), N'5272e51b-abf9-4b8d-941b-9edf70b26b8d')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'985549a0-aa08-4bac-a237-cf5efa3bab33', N'6eff97ae-bd8f-4413-ab4b-f5fcc1d3e6d1', 1, N'Rà soát dữ liệu phục vụ kiểm định chất lượng — đợt 28', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5487997' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'c2e8fc49-cf9b-41e5-a83f-d1c87888c472', N'81a77bdb-f751-4257-90e1-b8d8886c363f', 1, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 64', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6259019' AS DateTime2), N'd3ef2596-38fb-4b23-a147-2f21185746f4')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'7545ce4b-57b6-400d-b5fc-d20a03f1534c', N'4ee0a6c8-b408-48a4-96bb-afe8015d0df4', 1, N'Thông báo rà soát cơ sở vật chất — đợt 38', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5521896' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'df57f639-f910-4aa6-988e-d41c41739598', N'5ab78362-d88a-481a-8b86-bb544db21ae0', 1, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 57', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6218568' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'd5707e9b-82db-42fb-a416-d8fd906554bb', N'24a9bca5-ca3f-401c-8828-f3cf9fc5fc4c', 1, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 44', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6173333' AS DateTime2), N'd3ef2596-38fb-4b23-a147-2f21185746f4')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'c768aeea-2f7a-4878-8dd2-daca8e8fbe56', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 1, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-f54bb14f', N'Dữ liệu giả lập để kiểm tra giao diện thật, không phải tài liệu nhà trường.', CAST(N'2026-11-16T11:47:44.8873766' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'7e5b93a3-4f75-46af-82e5-dddbfaa77cae', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 7, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-f54bb14f', N'Nội dung điều chỉnh: approve', CAST(N'2026-11-16T11:47:57.0264784' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'a4504bc6-5c84-4998-85cd-e0354865749a', N'dd39d58c-d9d7-490b-835f-7ea5d7f799e2', 1, N'Kế hoạch tập huấn chuyển đổi số — đợt 67', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6285825' AS DateTime2), N'0852cedb-c530-4326-943a-43dec8c0a7fa')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'8b7c335a-1c4b-4007-b89a-e438fa11200d', N'f42fb257-172d-4849-949a-dedb0c7af46c', 1, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 23', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5470442' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'9f492726-0771-4a73-bd67-e88e29df2d06', N'2e2b8495-2982-40c5-8a12-fe023102161e', 6, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-c373890f', N'Nội dung điều chỉnh: approve', CAST(N'2026-11-16T10:06:13.7695631' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'4cac98fa-6c02-4317-844e-eb069182b918', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 6, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-f54bb14f', N'Nội dung điều chỉnh: approve', CAST(N'2026-11-16T11:47:54.8452879' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'ba04eb14-c22c-4aff-ab2e-ebedcb2cb7ef', N'7aba27c5-71ef-4fe7-8a3f-ae76ab361d4e', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 69', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6294497' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'eac94cf8-737a-4e7e-9e77-ef38de3b0559', N'c2f434fd-7732-4739-9852-330a2c933d6a', 1, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 16', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5443986' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'5b6ce799-2e8c-4a83-9edc-f29411340054', N'31609982-5c50-4784-9406-9fde542e3500', 1, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 51', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6198080' AS DateTime2), N'0852cedb-c530-4326-943a-43dec8c0a7fa')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'2f2c7150-3ddf-4a46-bb31-f3d9e51bf1f7', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 4, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-f54bb14f', N'Nội dung điều chỉnh: changes', CAST(N'2026-11-16T11:47:51.9122388' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'bf6d13e3-7a74-4524-bdc1-f4750eae8175', N'1fa6b1d9-a6a8-495f-a666-464f18592b6f', 1, N'Triển khai kế hoạch nâng cao chất lượng đào tạo — đợt 06', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5257749' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'e09f4dd8-285e-4c43-9eb9-f63929140995', N'7e5ae459-d2ae-4500-836f-0b9f7de643a3', 1, N'Kế hoạch tổ chức tuần sinh hoạt công dân đầu khóa — đợt 08', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5399968' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'ec3ef1cc-948f-49f1-8c79-f7164fba2470', N'2fa8d912-8b99-4e9b-8451-cd0ab744e315', 1, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 65', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6268250' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'd289cc4e-9715-49e2-a9c6-f9a75d428a6c', N'bbd92715-df3a-41a0-a4a7-e94c2f95d0a4', 1, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 02', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.4644284' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'4f3c7978-66a8-4638-8b6c-fa221ba8d239', N'd1bcd859-77cd-418f-9a01-acc15c12c251', 1, N'Kế hoạch tập huấn chuyển đổi số — đợt 04', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5245828' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'963d3855-3f3c-4a68-b79c-fbbd9877bf4b', N'238a66df-7577-407b-910d-2712d1fd82c1', 3, N'Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. Rà soát hồ sơ và phối hợp xử lý tiếng Việt có dấu. NTU-BROWSER-2026-11-16-f54bb14f', N'', CAST(N'2026-11-16T11:48:21.9839945' AS DateTime2), N'c0150f53-3364-4940-8244-f8d71f16385a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'f8d83a3d-fe74-48c1-82cc-fc41983d6f42', N'3c9c6261-1059-47ec-afcd-b89f49975e89', 5, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-f54bb14f', N'Nội dung điều chỉnh: approve', CAST(N'2026-11-16T11:47:54.0519233' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'7d21fa1e-7cca-4da4-a117-fdc7dc32948e', N'2e2b8495-2982-40c5-8a12-fe023102161e', 5, N'Nghiệm thu giao diện công văn đi · NTU-BROWSER-2026-11-16-c373890f', N'Nội dung điều chỉnh: approve', CAST(N'2026-11-16T10:06:12.1282160' AS DateTime2), N'8f3900ab-446e-4be8-baae-cb784761ff5a')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'10eb0c06-a106-46fd-b93c-fe7fbc75e621', N'c786a280-ec4d-4557-b7e3-6affa67590ee', 1, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 37', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.5519111' AS DateTime2), N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1')
GO
INSERT [dbo].[DocumentVersion] ([Id], [DocumentId], [Number], [Subject], [Content], [CreatedUtc], [AuthorId]) VALUES (N'c7f72da3-262c-45f1-a02b-fedfe6dc4aad', N'92d76ff2-f29f-430a-8bd5-aac95b189019', 1, N'Đề nghị phối hợp tổ chức hội thảo khoa học — đợt 58', N'Dữ liệu hoàn toàn giả lập phục vụ trình diễn. Đề nghị đơn vị rà soát, phối hợp thực hiện và báo cáo kết quả theo hạn được giao.', CAST(N'2026-11-16T10:04:26.6221869' AS DateTime2), N'5272e51b-abf9-4b8d-941b-9edf70b26b8d')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'6d50b5f6-9570-4bd7-ada3-0a6f7928237f', CAST(N'2026-10-28' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'7e5ae459-d2ae-4500-836f-0b9f7de643a3', CAST(N'2026-11-09' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'685623f0-92c3-4bb9-82d5-107dee29b8df', CAST(N'2026-10-15' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'c7348fdb-01b8-4660-afe7-1bd5a076fd98', CAST(N'2026-11-06' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'c2f434fd-7732-4739-9852-330a2c933d6a', CAST(N'2026-11-01' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'8c1b4037-6dbd-47ff-b69d-34b8866feefa', CAST(N'2026-10-18' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'8fe5067b-b327-4270-bbb9-443862da894e', CAST(N'2026-10-21' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'c2d0cd67-185b-4f43-b40c-454c31d68475', CAST(N'2026-10-23' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'1fa6b1d9-a6a8-495f-a666-464f18592b6f', CAST(N'2026-11-11' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'44efe2b5-67a1-4fe4-9f73-5e24df9b3906', CAST(N'2026-11-04' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'84e8bffb-7a38-4f1c-8ac8-64a361353981', CAST(N'2026-10-29' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'b1e2fd81-354a-41bd-9f8c-674cb73e1b32', CAST(N'2026-10-12' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'c786a280-ec4d-4557-b7e3-6affa67590ee', CAST(N'2026-10-11' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'4fd406bd-f820-4f16-9cc5-6de0693b970b', CAST(N'2026-11-05' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'dea44cf1-00ce-4584-a1f5-75db895f2e5f', CAST(N'2026-10-22' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'3406dfe2-4ddf-4706-8b08-78ce9b9ea738', CAST(N'2026-11-14' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'5ee9b41b-3a77-4984-ba4b-7b071839081d', CAST(N'2026-10-30' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'71fa4f66-8647-4cf9-ae2c-7c8bee612f36', CAST(N'2026-11-03' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'c3aa3717-c372-4047-bd67-834cbd08768b', CAST(N'2026-11-12' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'7c563de3-7df9-4f34-8378-87ef44d36895', CAST(N'2026-11-02' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'2f64041e-621e-4d4b-a017-88c876c44794', CAST(N'2026-10-16' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'86c91a3b-e090-4dd9-b833-8e83f9454489', CAST(N'2026-10-09' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'eb8da295-23d8-4575-a59a-93de099cbce2', CAST(N'2026-11-17' AS Date), 1, N'Điện tử', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'a6214459-6807-4e0b-aa1a-943cdad69c8d', CAST(N'2026-11-10' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'72adf1c4-79e8-4072-943e-962f85bd68fc', CAST(N'2026-10-08' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'5a9707aa-7530-497e-8880-9f0e140539c1', CAST(N'2026-10-14' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'50b3f770-e46e-4356-8a2b-a8228d062181', CAST(N'2026-11-16' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'1067d1b0-885d-4cc3-9416-a98a5be2af20', CAST(N'2026-10-31' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'd1bcd859-77cd-418f-9a01-acc15c12c251', CAST(N'2026-11-13' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'4ee0a6c8-b408-48a4-96bb-afe8015d0df4', CAST(N'2026-10-10' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'19afa379-ef9d-488c-8b11-b185a04193cd', CAST(N'2026-10-27' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'5b19116e-25ac-4778-8067-c138f5c8eb0b', CAST(N'2026-10-24' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'4c527edd-5fbf-4fe5-b396-c4ef25af56fb', CAST(N'2026-10-17' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'41440d21-c164-497d-9b3c-cd1cc2d5bbc2', CAST(N'2026-11-08' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'4bfb1c48-e452-4509-8201-d3282c88036a', CAST(N'2026-11-16' AS Date), 1, N'Điện tử', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'd210176d-bc4c-40db-8035-d75529bd55d9', CAST(N'2026-10-19' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'a0f1a0b9-fcc9-4a47-8cc8-d8ff4ad15d5e', CAST(N'2026-11-07' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'f42fb257-172d-4849-949a-dedb0c7af46c', CAST(N'2026-10-25' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', CAST(N'2026-11-16' AS Date), 1, N'Điện tử', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'e67f04b8-66b1-4e0b-926e-e5182ca70a87', CAST(N'2026-10-13' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'bbd92715-df3a-41a0-a4a7-e94c2f95d0a4', CAST(N'2026-11-15' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'6eff97ae-bd8f-4413-ab4b-f5fcc1d3e6d1', CAST(N'2026-10-20' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[IncomingDetails] ([DocumentId], [ReceivedDate], [PageCount], [Channel], [DateExceptionReason]) VALUES (N'530a479f-4894-4f33-bbb6-febc1a51ad30', CAST(N'2026-10-26' AS Date), 1, N'Trực tiếp', N'')
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'683dadaf-817e-4ea9-b9bb-0001c3cd0624', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'8fe5067b-b327-4270-bbb9-443862da894e', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5487629' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'8b7ad503-4213-4afe-aacd-0128aa992286', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Ghi nhận đã gửi', 0, CAST(N'2026-11-16T11:47:59.7242826' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'f9919e26-c17c-4c66-ae66-02379ee982bb', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Yêu cầu bổ sung', 0, CAST(N'2026-11-17T14:23:31.8102570' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'e9f29634-8cd0-4418-960b-04017f8ed772', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'c3aa3717-c372-4047-bd67-834cbd08768b', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5257313' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'79e123a5-2626-4913-9d83-05a0cdd778fe', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Đăng ký vào sổ', 0, CAST(N'2026-11-16T10:04:55.0575703' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'1a464fb8-696d-45f0-8487-08d08bf67cc1', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Lưu trữ', 0, CAST(N'2026-11-16T11:47:37.4387378' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'710732e7-891e-43a1-999b-093d81960dff', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Tiếp nhận công việc', 0, CAST(N'2026-11-16T11:47:30.4879642' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'b50f07cf-98d1-4a39-81a6-09e4463d98b9', N'c0150f53-3364-4940-8244-f8d71f16385a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trình phê duyệt', 0, CAST(N'2026-11-17T14:24:36.2629637' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'f8f734f8-b3bb-4b6d-acf0-09f36f9aa75f', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Từ chối', 0, CAST(N'2026-11-16T10:05:58.7997704' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'7f73a277-61bb-4e1e-8b45-0a40c41d0c36', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Phê duyệt', 0, CAST(N'2026-11-17T14:24:37.7732804' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'1dd992de-22ff-44c9-a7a6-0a5827354031', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Phân công xử lý', 0, CAST(N'2026-11-16T11:47:28.9003591' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'f0ae03f8-b67e-4ae3-afc6-0a8e46acda9e', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'5b19116e-25ac-4778-8067-c138f5c8eb0b', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5476717' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'af40de19-7dff-49ee-b444-0b60f3dbe48c', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Ghi nhận tiếp nhận', 0, CAST(N'2026-11-17T14:24:56.6690484' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'9f9a6b96-88be-4656-8078-0c9170cf3cde', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Yêu cầu bổ sung', 0, CAST(N'2026-11-16T10:05:23.3168581' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'fba3bc7c-9db4-4b2c-82f4-0e2d99c97d2b', N'c0150f53-3364-4940-8244-f8d71f16385a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trình phê duyệt', 0, CAST(N'2026-11-17T14:24:17.6252683' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'2708988d-7272-4ea3-8ef0-12785fc0b0a3', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'4c527edd-5fbf-4fe5-b396-c4ef25af56fb', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3773008' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'259444d1-b7f4-48a3-8b58-12de51097dab', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'84e8bffb-7a38-4f1c-8ac8-64a361353981', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5458774' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'9d01f138-bedb-41fb-9452-14d83b4e6246', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Đăng ký vào sổ', 0, CAST(N'2026-11-16T11:47:27.1284195' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'641c8b41-b477-4037-ade1-17ddaf29e9a8', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Mở lại hồ sơ', 0, CAST(N'2026-11-17T14:24:59.5503837' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'82501972-05af-4f63-bcf4-182aa803cd50', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Phê duyệt', 0, CAST(N'2026-11-16T10:06:20.0027784' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'8b57bf80-d1a3-4df6-be71-1cf2b92d66eb', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Ghi nhận đã gửi', 0, CAST(N'2026-11-16T10:06:34.5962642' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'25d6cea5-e82a-420e-966e-1d5aa256f7f3', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Cập nhật tiến độ', 0, CAST(N'2026-11-17T14:23:24.7932142' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'fcfd6f23-1a9a-4b45-9ea3-1de5a49f1e8e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Lưu trữ', 0, CAST(N'2026-11-16T11:48:03.5197050' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'd2a212bc-0bc5-448b-8ef1-1df950b8f057', N'e3dc7b49-0d39-4ae6-882d-58a04932cccf', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Thu hồi', 0, CAST(N'2026-11-16T11:48:02.8386877' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'af6adacc-ecd7-43d0-8f0e-1fef7be104fb', N'c0150f53-3364-4940-8244-f8d71f16385a', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Nộp kết quả', 0, CAST(N'2026-11-16T11:47:35.0892117' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'48c964c6-e2eb-4275-9b8c-21991ba5c92c', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Xin gia hạn', 0, CAST(N'2026-11-16T11:47:31.0556211' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'8a2177dd-549b-4581-8a21-22c040ac036f', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Lưu trữ', 0, CAST(N'2026-11-17T14:25:06.3317403' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'39b70339-c12b-446a-a68d-23fff3b4d12f', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Ghi nhận tiếp nhận', 0, CAST(N'2026-11-17T14:24:53.7491281' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'a4490a5c-bbca-48eb-a5b3-24b9a70fbe86', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Xin gia hạn', 0, CAST(N'2026-11-16T11:47:32.5275897' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'5d979857-ae72-4d60-abd7-27e75515bd62', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Cập nhật tiến độ', 0, CAST(N'2026-11-16T11:47:33.7840784' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'5249dfcb-91b0-4156-bc39-27fbc61ad812', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'c7348fdb-01b8-4660-afe7-1bd5a076fd98', N'Công việc sắp đến hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3790328' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'ca17914e-6c12-4b37-9260-2a7cf00aff9f', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Ghi nhận đã gửi', 0, CAST(N'2026-11-17T14:24:50.9106985' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'fe69be5f-d98d-4cdc-8813-2b07fdabc8d1', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'c3aa3717-c372-4047-bd67-834cbd08768b', N'Công việc sắp đến hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3791775' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'b9a9711a-d9df-42f1-bf84-2df37ded01c5', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Tiếp nhận công việc', 0, CAST(N'2026-11-17T14:23:11.6342088' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'7e888757-2356-4c68-8815-2e3502e33843', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'6d50b5f6-9570-4bd7-ada3-0a6f7928237f', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5462880' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'b21a11bb-f2ef-4e00-986c-302b707874dd', N'c0150f53-3364-4940-8244-f8d71f16385a', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Xin gia hạn', 0, CAST(N'2026-11-16T11:47:32.5276730' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'28e69f76-ecea-42fc-b542-34128f226fef', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Yêu cầu bổ sung', 0, CAST(N'2026-11-16T11:47:35.6697241' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'8ab9ef99-014a-4516-b11a-355ef1497650', N'c0150f53-3364-4940-8244-f8d71f16385a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trình phê duyệt', 0, CAST(N'2026-11-16T10:06:24.1026327' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'3c91b0f0-33c1-4261-afcb-3613b082b2a8', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'86c91a3b-e090-4dd9-b833-8e83f9454489', N'Công việc sắp đến hạn xử lý', 0, CAST(N'2026-11-16T10:04:27.9722498' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'5e21040c-967d-4ac9-ad17-380531d3437a', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Lưu trữ', 0, CAST(N'2026-11-16T11:48:04.9369947' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'33309286-824f-44e0-b7fb-399b9fa161e3', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'84e8bffb-7a38-4f1c-8ac8-64a361353981', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-16T10:04:27.9719198' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'4117675c-8f9c-4dae-b782-3bbc9dd33e4d', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'e67f04b8-66b1-4e0b-926e-e5182ca70a87', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5515844' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'3dd84e5f-7019-4f5b-a149-3c8a5e80654c', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Cập nhật tiến độ', 0, CAST(N'2026-11-16T10:05:16.0375643' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'e89d03ac-07c5-4c3a-a0e6-3dc39b357624', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Nộp kết quả', 0, CAST(N'2026-11-16T10:05:20.6961024' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'a9abf8c0-af50-43f9-b2e7-3f173c62cb5d', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'c2d0cd67-185b-4f43-b40c-454c31d68475', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5480404' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'2ed4c682-9ec6-4d7f-868c-40e7daadf914', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Thu hồi', 0, CAST(N'2026-11-17T14:25:01.2303613' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'6931e3b7-c7f7-44ae-b42f-411191b9ddee', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'3406dfe2-4ddf-4706-8b08-78ce9b9ea738', N'Công việc sắp đến hạn xử lý', 0, CAST(N'2026-11-16T10:04:27.9722988' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'fcb486dd-629d-4c2f-8ae0-41d2e6daf1c5', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Xin gia hạn', 0, CAST(N'2026-11-17T14:23:19.4051726' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'5de814f7-ee63-451c-80a7-42be6f67f2db', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Từ chối gia hạn', 0, CAST(N'2026-11-17T14:23:17.0089038' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'09a19d88-67e1-41c9-a24f-43611e3294fe', N'c0150f53-3364-4940-8244-f8d71f16385a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trình phê duyệt', 0, CAST(N'2026-11-16T11:47:52.4469074' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'f093d852-961f-4feb-99e3-438a55dcf066', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'19afa379-ef9d-488c-8b11-b185a04193cd', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5467131' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'20f85ebd-4a1b-4c45-9671-43efef19b134', N'c0150f53-3364-4940-8244-f8d71f16385a', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Nộp kết quả', 0, CAST(N'2026-11-17T14:23:35.7444077' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'e25aa06f-d76a-4692-949f-4437220f6f5d', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Duyệt gia hạn', 0, CAST(N'2026-11-16T11:47:33.1390970' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'aead0e19-d694-4ee0-8476-46627646b206', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Phê duyệt', 0, CAST(N'2026-11-16T11:47:57.9948349' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'1df5e8de-8206-4d6a-8c87-48072e296b8e', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'd1bcd859-77cd-418f-9a01-acc15c12c251', N'Công việc sắp đến hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3787243' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'7ca896aa-260d-4826-b7fd-4827dd21d145', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Phân công xử lý', 0, CAST(N'2026-11-17T14:23:05.1667531' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'db09d61e-1dfc-4edc-baa2-493f5a45e3d7', N'e3dc7b49-0d39-4ae6-882d-58a04932cccf', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Cấp số và phát hành', 0, CAST(N'2026-11-17T14:24:48.6859070' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'15b6597b-9140-47e0-992b-495003aedcd8', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Phê duyệt', 0, CAST(N'2026-11-17T14:24:40.0929252' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'bfe843ce-0ef5-49af-b7b7-4a732e730052', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'72adf1c4-79e8-4072-943e-962f85bd68fc', N'Công việc sắp đến hạn xử lý', 0, CAST(N'2026-11-16T10:04:27.9723478' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'ee02f6dc-5642-4d38-8c06-4bcd7c334022', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Từ chối gia hạn', 0, CAST(N'2026-11-17T14:23:17.0089705' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'd42c991d-b3c6-4eb2-b24b-4cbaade7a8b0', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Mở lại hồ sơ', 0, CAST(N'2026-11-16T10:06:39.8133619' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'e668d403-abd7-4f80-8d92-4f439c5d45f8', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'd1bcd859-77cd-418f-9a01-acc15c12c251', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5252962' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'77f1581f-05c2-43a2-a76f-4fad9d4874e3', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Lưu trữ', 0, CAST(N'2026-11-16T11:48:01.7848741' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'8da4ddab-7e95-4bc2-83fb-51833a838466', N'c0150f53-3364-4940-8244-f8d71f16385a', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Xin gia hạn', 0, CAST(N'2026-11-16T10:05:05.1895959' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'b2d1d330-4016-4495-92ed-540384bf6862', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'c2d0cd67-185b-4f43-b40c-454c31d68475', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-16T10:04:27.9715878' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'4518ccec-3fa4-4d1e-8c0a-545c6603a942', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'c2d0cd67-185b-4f43-b40c-454c31d68475', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3240658' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'ce335d62-26c4-4cc3-888d-57a6f477417a', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Xin gia hạn', 0, CAST(N'2026-11-17T14:23:14.2548812' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'b66538a0-4f17-4365-a615-598d48bf0033', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'dea44cf1-00ce-4584-a1f5-75db895f2e5f', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3775202' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'8a9eb641-29de-4900-8226-5a7254582978', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'5a9707aa-7530-497e-8880-9f0e140539c1', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5511836' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'f67cc85c-2af2-4caf-a778-5cdff6d5baa1', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Phê duyệt', 0, CAST(N'2026-11-16T10:06:17.7559140' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'7bd21d7d-02f4-4197-9b28-5d86960cdea5', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Đăng ký vào sổ', 0, CAST(N'2026-11-17T14:22:59.9386570' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'62eb8817-364f-4e6a-ac71-5dc9434d9273', N'c0150f53-3364-4940-8244-f8d71f16385a', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Nộp kết quả', 0, CAST(N'2026-11-16T11:47:36.2480100' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'd58c1ce7-ffb7-43f1-9e2c-5e91c2129842', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Lưu trữ', 0, CAST(N'2026-11-17T14:23:41.8753755' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'c7af854b-8cec-4a56-8ab8-5f2a57f5a2b7', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'4fd406bd-f820-4f16-9cc5-6de0693b970b', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5432679' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'07b0ae3f-cd54-49f8-9db4-5f8cbc39e7c6', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Mở lại hồ sơ', 0, CAST(N'2026-11-17T14:25:04.6526221' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'bb74b246-54bd-47cc-9483-5f9a788cd535', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Từ chối gia hạn', 0, CAST(N'2026-11-16T11:47:31.8670788' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'fc737592-5006-4c5f-a957-5fae3bfa65e0', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'86c91a3b-e090-4dd9-b833-8e83f9454489', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3783308' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'0c9e66fe-ddcb-4a59-8380-614a751058df', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Yêu cầu chỉnh sửa', 0, CAST(N'2026-11-16T10:06:08.3050910' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'1d66ea7a-61ed-473a-9c2c-63519cf2baa5', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Yêu cầu bổ sung', 0, CAST(N'2026-11-16T10:05:23.3168219' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'b1fdc7b2-3fa1-41a0-ab0c-67355814fb0d', N'e3dc7b49-0d39-4ae6-882d-58a04932cccf', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Cấp số và phát hành', 0, CAST(N'2026-11-16T10:06:30.0198998' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'ba1b658e-12eb-484b-82f8-678ab51b8c66', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Duyệt gia hạn', 0, CAST(N'2026-11-16T11:47:33.1390234' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'b5187e20-8b0c-4a30-a676-6dfc6b4d207f', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Duyệt gia hạn', 0, CAST(N'2026-11-17T14:23:22.2367085' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'2bb3d8bf-a76b-4b12-ba4e-6fa054c8ce50', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'6eff97ae-bd8f-4413-ab4b-f5fcc1d3e6d1', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5491855' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'0cdace6c-c51d-4d70-a34f-714c0ad18a43', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'dea44cf1-00ce-4584-a1f5-75db895f2e5f', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5484000' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'c1bf5f51-1cf3-4132-aa75-7175deb5b225', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'd1bcd859-77cd-418f-9a01-acc15c12c251', N'Công việc sắp đến hạn xử lý', 0, CAST(N'2026-11-16T10:04:27.9724423' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'6d6e6442-4a38-4538-82d8-752e840ba5fc', N'c0150f53-3364-4940-8244-f8d71f16385a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trình phê duyệt', 0, CAST(N'2026-11-16T11:47:55.4500238' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'dccf2238-7e86-4509-a9bf-75abcc16e9e1', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Mở lại hồ sơ', 0, CAST(N'2026-11-16T11:48:02.3125002' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'b707a0ef-fa33-45ce-8675-760d119afb31', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Yêu cầu chỉnh sửa', 0, CAST(N'2026-11-16T11:47:52.9570823' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'dd4f93ba-ffc2-4360-8263-767388c120b0', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Lưu trữ', 0, CAST(N'2026-11-17T14:24:58.2473262' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'415c7946-f3a3-45b8-b2d4-767fa70ee741', N'c0150f53-3364-4940-8244-f8d71f16385a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trình phê duyệt', 0, CAST(N'2026-11-16T10:06:15.6051696' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'4c59968e-54fb-40bc-907a-7a8ea2ad5c0a', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Phân công xử lý', 0, CAST(N'2026-11-16T10:04:58.8049659' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'41498d0d-b17f-4a45-b672-7b411dd25045', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Xác nhận kết quả', 0, CAST(N'2026-11-16T11:47:36.8198396' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'c338b7a7-1e48-4678-be8e-7d49170e9d86', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Yêu cầu chỉnh sửa', 0, CAST(N'2026-11-17T14:24:30.0229717' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'af9998bd-973f-4ea0-b07c-7d7eaa2a62ef', N'c0150f53-3364-4940-8244-f8d71f16385a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trình phê duyệt', 0, CAST(N'2026-11-17T14:24:28.0160127' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'4c1db196-fdf7-4e53-8f74-7dd6ae8da8f7', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Từ chối', 0, CAST(N'2026-11-17T14:24:21.2335285' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'507dd96e-b332-47a4-89d7-7f3dde8f7321', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Phê duyệt', 0, CAST(N'2026-11-17T14:24:45.1457746' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'5668eb7b-3e87-4382-aa67-8214c79fdc33', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'4c527edd-5fbf-4fe5-b396-c4ef25af56fb', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-16T10:04:27.9719877' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'd337cfba-29e6-4529-91b4-8339e7406cc9', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Phân công xử lý', 0, CAST(N'2026-11-17T14:23:05.1666620' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'28774c82-4d87-4eb3-b05e-83d268e221bf', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Xác nhận kết quả', 0, CAST(N'2026-11-17T14:23:38.6802748' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'49b02436-493c-4875-8077-849fd05cea4d', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Phân công xử lý', 0, CAST(N'2026-11-16T10:04:58.8051010' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'4fa1b2e1-7916-4b73-85c2-85cb085eed57', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Thu hồi', 0, CAST(N'2026-11-16T10:06:41.7452319' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'5e2ba100-3a79-48b8-967f-85de04addee2', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Phê duyệt', 0, CAST(N'2026-11-16T10:06:26.2199769' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'a4dd10d3-0c99-429a-b4eb-87ea11555e0b', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Cấp số và phát hành', 0, CAST(N'2026-11-16T10:06:30.0199202' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'988359ab-a874-43d8-82a0-88c3db77e79c', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'1fa6b1d9-a6a8-495f-a666-464f18592b6f', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5272198' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'fb83defe-a97e-4fe4-afc6-89841e86fc0c', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'72adf1c4-79e8-4072-943e-962f85bd68fc', N'Công việc sắp đến hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3787981' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'ffcd3533-7acb-442c-b8d5-8a2b6323642c', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Ghi nhận tiếp nhận', 0, CAST(N'2026-11-16T10:06:35.9142303' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'62f7d6b4-2e78-49d6-985d-8a3694fb277e', N'c0150f53-3364-4940-8244-f8d71f16385a', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Xin gia hạn', 0, CAST(N'2026-11-17T14:23:14.2549612' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'3929e55a-d63b-4533-8323-905e44f26082', N'c0150f53-3364-4940-8244-f8d71f16385a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trình phê duyệt', 0, CAST(N'2026-11-16T10:06:06.0873522' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'0f6c98c2-2ecc-4395-a8ae-9073a0ff82bd', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Nộp kết quả', 0, CAST(N'2026-11-17T14:23:28.8799020' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'4c1d7295-636a-4083-8d12-91bd872bb4b2', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Duyệt gia hạn', 0, CAST(N'2026-11-16T10:05:13.1681357' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'64df7c37-d3a4-487d-bb14-9293db6023df', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Phê duyệt', 0, CAST(N'2026-11-16T11:47:55.8696688' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'76c29629-8fb4-4dda-a297-934c00579edd', N'c0150f53-3364-4940-8244-f8d71f16385a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trình phê duyệt', 0, CAST(N'2026-11-16T11:47:57.5977683' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'a6922149-2268-42a7-bc70-93db56b51b6b', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'685623f0-92c3-4bb9-82d5-107dee29b8df', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3781318' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'009adb9d-2dce-4dba-8925-98e03d513581', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'4ee0a6c8-b408-48a4-96bb-afe8015d0df4', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3776297' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'bbdcf159-5fbb-4569-991c-99650df1db26', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'71fa4f66-8647-4cf9-ae2c-7c8bee612f36', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5440695' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'264745c8-0372-4894-8faf-9ae34b340a35', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Phê duyệt', 0, CAST(N'2026-11-17T14:24:45.1457406' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'f682f10b-08a6-471e-92e5-9b24edcb8b31', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Lưu trữ', 0, CAST(N'2026-11-16T10:06:37.5094564' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'e383b7af-683f-4804-acf0-9d14ddb39d16', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'a0f1a0b9-fcc9-4a47-8cc8-d8ff4ad15d5e', N'Công việc sắp đến hạn xử lý', 0, CAST(N'2026-11-16T10:04:27.9723951' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'f54a77cd-c941-44e4-822e-9e268830a470', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Ghi nhận đã gửi', 0, CAST(N'2026-11-17T14:24:55.5787856' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'1e2506ad-7c7a-4988-8831-a0a848bfc559', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Phê duyệt', 0, CAST(N'2026-11-16T10:06:28.3742789' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'9e557d4d-b8f7-4c0f-87ad-a17b59150307', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'4ee0a6c8-b408-48a4-96bb-afe8015d0df4', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5525431' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'be22e343-0005-4987-99dc-a191594aaec4', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'dea44cf1-00ce-4584-a1f5-75db895f2e5f', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-16T10:04:27.9720983' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'4035f316-7991-4919-9b7c-a4471422367a', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Lưu trữ', 0, CAST(N'2026-11-16T10:06:43.7061767' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'1cccbabc-c977-4e99-8537-a51d13f9a903', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'72adf1c4-79e8-4072-943e-962f85bd68fc', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5532707' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'1486c0dd-110c-4e13-96b5-a529517754e3', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Ghi nhận tiếp nhận', 0, CAST(N'2026-11-16T10:06:33.0155245' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'90f7571f-022d-4493-9746-a6f8d6d92076', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Phê duyệt', 0, CAST(N'2026-11-16T10:06:26.2199489' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'66f0a9a4-3901-46c3-96c7-a9868f9ebdef', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'2f64041e-621e-4d4b-a017-88c876c44794', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-16T10:04:27.9720461' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'a39fd15b-a89c-4402-9baf-ab964081ea9e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Duyệt gia hạn', 0, CAST(N'2026-11-17T14:23:22.2368655' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'c547e175-d3db-4195-aa30-ac66fc185ebb', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'c7348fdb-01b8-4660-afe7-1bd5a076fd98', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5428246' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'91a2ccb8-c7dc-497d-99ee-aebd60fe40ea', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'86c91a3b-e090-4dd9-b833-8e83f9454489', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5529181' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'ee29d19a-1e4f-493f-821d-af73807e152d', N'c0150f53-3364-4940-8244-f8d71f16385a', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Nộp kết quả', 0, CAST(N'2026-11-16T10:05:20.6961240' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'0f446bdc-9243-42ae-aae0-af9a0f8a870c', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Nộp kết quả', 0, CAST(N'2026-11-16T10:05:26.3177825' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'7312c578-2f10-430c-bc5a-afa3aaf507e5', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'4ee0a6c8-b408-48a4-96bb-afe8015d0df4', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-16T10:04:27.9721507' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'9dcc627d-1fa6-4d60-a4aa-b0108a4b3862', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Ghi nhận tiếp nhận', 0, CAST(N'2026-11-16T11:48:00.1605620' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'e4d049ed-60b1-4e67-b55b-b01a320eb25a', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Cấp số và phát hành', 0, CAST(N'2026-11-16T11:47:59.0110273' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'55a35d21-8ff3-4330-bef6-b0cfc7b3f293', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Nộp kết quả', 0, CAST(N'2026-11-16T11:47:36.2479747' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'e36d2e29-7f9d-4cc2-a997-b0fd575dd00f', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Mở lại hồ sơ', 0, CAST(N'2026-11-16T10:06:45.4103187' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'746cabe2-a07b-4f3f-bce8-b1157ce6a9c0', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Phê duyệt', 0, CAST(N'2026-11-16T11:47:56.5770949' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'507acda6-be13-4204-81eb-b29f3e5f423d', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Lưu trữ', 0, CAST(N'2026-11-17T14:25:03.2816194' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'e7e323cf-821f-44d5-9599-b617d100997e', N'c0150f53-3364-4940-8244-f8d71f16385a', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Nộp kết quả', 0, CAST(N'2026-11-17T14:23:28.8799582' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'05535e1e-2745-4134-bccc-b6fffda76252', N'c0150f53-3364-4940-8244-f8d71f16385a', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Xin gia hạn', 0, CAST(N'2026-11-16T10:05:10.7974288' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'352e6517-ec74-43d9-af69-b8d659ca9ce2', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Yêu cầu bổ sung', 0, CAST(N'2026-11-16T11:47:35.6695533' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'f8523bed-3199-4978-9c23-b9edcba956ae', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Lưu trữ', 0, CAST(N'2026-11-16T10:05:31.0939474' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'be694993-2ac3-4f08-b2b4-badb757126a5', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Ghi nhận tiếp nhận', 0, CAST(N'2026-11-16T11:48:01.1286198' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'34160c0f-16de-41a7-b931-bca230deaf0e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Từ chối gia hạn', 0, CAST(N'2026-11-16T11:47:31.8671279' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'ea66eae6-2362-4be9-b97c-bcfa412d6d23', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Mở lại hồ sơ', 0, CAST(N'2026-11-16T11:48:04.0735018' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'99333fa7-d219-4643-bc50-be3e69f40565', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Thu hồi', 0, CAST(N'2026-11-16T11:48:02.8386596' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'8486d4b7-ba62-4cb9-8bb1-be41f15662a8', N'c0150f53-3364-4940-8244-f8d71f16385a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trình phê duyệt', 0, CAST(N'2026-11-16T11:47:49.0891719' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'8deb6061-50cc-4fb1-8187-be6350dbb94b', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Xin gia hạn', 0, CAST(N'2026-11-16T10:05:10.7974036' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'0e0189d6-49dd-49e7-9c64-bf8e399f45ca', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Lưu trữ', 0, CAST(N'2026-11-16T10:06:47.2517101' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'03190b07-4bee-4df5-a3e0-c0d05a12121d', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'2f64041e-621e-4d4b-a017-88c876c44794', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5504683' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'940771d7-6aa9-40d5-822a-c0df10887071', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Ghi nhận đã gửi', 0, CAST(N'2026-11-16T10:06:31.9010982' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'40daa2d3-f139-4739-ace9-c1296c3b1993', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'a0f1a0b9-fcc9-4a47-8cc8-d8ff4ad15d5e', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5421526' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'fa7259a2-5338-4219-857c-c2e5601c0053', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'3406dfe2-4ddf-4706-8b08-78ce9b9ea738', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5087059' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'6530c990-aede-400e-9af2-c689ae85e113', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Xác nhận kết quả', 0, CAST(N'2026-11-17T14:23:38.6802025' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'c35f7da4-0120-477c-bbbf-c6aad8eaa9ad', N'e3dc7b49-0d39-4ae6-882d-58a04932cccf', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Cấp số và phát hành', 0, CAST(N'2026-11-16T11:47:59.0109712' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'04d9c609-87ba-4161-b463-c7518c94fb87', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'685623f0-92c3-4bb9-82d5-107dee29b8df', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5508292' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'0cd01baa-de47-447e-a9c9-c811d42cefa4', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Phê duyệt', 0, CAST(N'2026-11-16T11:47:57.9948552' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'7b9c37fd-d7ed-4ca5-9d15-c889eeb98978', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'4c527edd-5fbf-4fe5-b396-c4ef25af56fb', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5501141' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'e44ec8d0-bdbe-4567-a382-ca0358fa604b', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Xin gia hạn', 0, CAST(N'2026-11-16T10:05:05.1895409' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'0ff3d64e-65ed-419d-834c-ca97a352697c', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Phân công xử lý', 0, CAST(N'2026-11-16T11:47:28.9004347' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'e6990c5d-b845-436d-b4ac-cd6eff4f4a02', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'1067d1b0-885d-4cc3-9416-a98a5be2af20', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5450256' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'b3b27628-4822-4055-b06b-cf74cdeee3c6', N'e3dc7b49-0d39-4ae6-882d-58a04932cccf', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Thu hồi', 0, CAST(N'2026-11-16T10:06:41.7452625' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'77c9c5db-664e-47ba-9233-d09c09d32916', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'5ee9b41b-3a77-4984-ba4b-7b071839081d', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5454120' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'f557da98-c2ac-44a9-b84a-d0e5090e4707', N'c0150f53-3364-4940-8244-f8d71f16385a', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Xin gia hạn', 0, CAST(N'2026-11-17T14:23:19.4052532' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'c1c20ccc-a9d1-4886-aede-d2ef9b9387d0', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Nộp kết quả', 0, CAST(N'2026-11-17T14:23:35.7443199' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'4386086c-2ba0-4eb0-ba04-d6eb875cc710', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Cấp số và phát hành', 0, CAST(N'2026-11-17T14:24:48.6859279' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'15991f17-fa74-43a5-9a64-d7fbd7cc8170', N'c0150f53-3364-4940-8244-f8d71f16385a', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trình phê duyệt', 0, CAST(N'2026-11-16T10:05:55.3554027' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'f3bd8485-6ccf-409c-8501-d84e253efe3e', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'a0f1a0b9-fcc9-4a47-8cc8-d8ff4ad15d5e', N'Công việc sắp đến hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3789517' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'b5b0bd0e-3f28-40cb-9740-d8b940bb5896', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'a6214459-6807-4e0b-aa1a-943cdad69c8d', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5398685' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'03dfcdea-5648-424b-8539-dd6ded6cb0ed', N'c0150f53-3364-4940-8244-f8d71f16385a', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Nộp kết quả', 0, CAST(N'2026-11-16T10:05:26.3178066' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'f1983134-5b43-4324-8a02-e00c8841b11f', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'44efe2b5-67a1-4fe4-9f73-5e24df9b3906', N'Bạn có công việc được phân công trong dữ liệu minh họa', 0, CAST(N'2026-11-16T10:04:26.5436559' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'14a8a483-1a86-4155-8f47-e08d77582f88', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Ghi nhận đã gửi', 0, CAST(N'2026-11-16T11:48:00.7366860' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'fcaceaf0-14d9-4419-8b02-e4bd3185240b', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Xác nhận kết quả', 0, CAST(N'2026-11-16T10:05:28.1747601' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'baadb7e1-5604-4006-963c-e62daa0736b0', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Phê duyệt', 0, CAST(N'2026-11-16T11:47:58.4113183' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'28be0cb6-cc24-477b-8423-e6aa3838bbd9', N'c0150f53-3364-4940-8244-f8d71f16385a', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Xin gia hạn', 0, CAST(N'2026-11-16T11:47:31.0557009' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'20c3a95c-cd45-45a4-9dea-e6c998f8b301', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Phê duyệt', 0, CAST(N'2026-11-17T14:24:37.7732581' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'3b6be99e-b865-4d3a-b760-e81e72218da0', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Tiếp nhận công việc', 0, CAST(N'2026-11-16T10:05:02.6314789' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'52ea2470-4634-489a-935f-e985d5e63332', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Xác nhận kết quả', 0, CAST(N'2026-11-16T10:05:28.1747056' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'44e5c5a5-1c2b-4203-b82b-edd8f89f2f0e', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'84e8bffb-7a38-4f1c-8ac8-64a361353981', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3768450' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'eb454523-94f1-4f60-9de3-ee6917cfa1d5', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'685623f0-92c3-4bb9-82d5-107dee29b8df', N'Công việc sắp đến hạn xử lý', 0, CAST(N'2026-11-16T10:04:27.9722023' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'ae966306-6814-4bef-ac33-efdd99d753cb', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Phê duyệt', 0, CAST(N'2026-11-16T11:47:55.8696197' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'7494541f-0b1b-4c3f-aaaa-efe5b8e94f74', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Phê duyệt', 0, CAST(N'2026-11-17T14:24:47.3878918' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'eadc18ee-235a-4b96-aa28-f2d567565c44', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'2f64041e-621e-4d4b-a017-88c876c44794', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3778613' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'80e7dea2-de73-4604-b2f7-f610378aa3f7', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Phê duyệt', 0, CAST(N'2026-11-16T10:06:17.7559315' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'101f26f7-2cc0-4943-8dbb-f6a9a73270c7', N'c0150f53-3364-4940-8244-f8d71f16385a', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trình phê duyệt', 0, CAST(N'2026-11-17T14:24:43.2488343' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'ca3c1ce7-c31d-4b5b-80b3-f753c7374984', N'e3dc7b49-0d39-4ae6-882d-58a04932cccf', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Thu hồi', 0, CAST(N'2026-11-17T14:25:01.2303777' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'1cca2d4a-9f4d-46a4-ae97-f7f68651b489', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Yêu cầu bổ sung', 0, CAST(N'2026-11-17T14:23:31.8102069' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'45087c7f-9dbc-4dd5-96f3-f907e6d33fdf', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Duyệt gia hạn', 0, CAST(N'2026-11-16T10:05:13.1680701' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'899d1772-9128-4aac-96a8-f96d2eb7bbbe', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Nộp kết quả', 0, CAST(N'2026-11-16T11:47:35.0891142' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'c9a41075-7362-4d41-9c4f-f9ec1f5c99dd', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'3406dfe2-4ddf-4706-8b08-78ce9b9ea738', N'Công việc đã quá hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3786265' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'0c9d9b21-4226-4373-8ee8-fa480ad3a430', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'1067d1b0-885d-4cc3-9416-a98a5be2af20', N'Công việc sắp đến hạn xử lý', 0, CAST(N'2026-11-17T13:42:50.3791064' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'a4e516bb-9fad-406d-9582-fae116eaac5f', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Xác nhận kết quả', 0, CAST(N'2026-11-16T11:47:36.8197369' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'8284a7ba-f5aa-4fd7-a5bc-fc5282384033', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Từ chối gia hạn', 0, CAST(N'2026-11-16T10:05:08.3334382' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'9e57eb50-9e64-4be5-b913-fe79133ef628', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Từ chối gia hạn', 0, CAST(N'2026-11-16T10:05:08.3335129' AS DateTime2))
GO
INSERT [dbo].[Notifications] ([Id], [UserId], [DocumentId], [Message], [IsRead], [CreatedUtc]) VALUES (N'f28c0f8e-0ac7-4968-9f82-ff4d7177dc43', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Từ chối', 0, CAST(N'2026-11-16T11:47:50.3767963' AS DateTime2))
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'6c975ea1-89d4-420a-85d8-0385d5ef486a', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'11aa6a5c-0ecf-43b0-b4ba-0b0156ea9479', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'da7ae49d-5dcd-4446-bce7-165612182d23', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'238a66df-7577-407b-910d-2712d1fd82c1', NULL, N'', N'Hình thức thử 5dd35622')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'ce5d06bb-71d3-4020-83aa-2ad6b5689c6d', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'c1b8254a-e3ea-4a33-8f12-2b95d906aa41', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'1c642f3c-f00c-42ab-b028-3f3822ad5e66', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'83b2e262-2644-45cd-8cf8-416ec7da8452', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'b6e35e81-c6a2-4e62-b3da-47ae9e28df1f', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'88886880-ea08-43f4-b9ec-4e0ec3f6f85a', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'61620f60-2f9f-4018-8645-4e9e6c493279', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'290aa4f6-e435-4144-b68c-509e89a76aa9', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'ef9d8d7b-9045-41d9-b133-5365cab854ab', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'dd39d58c-d9d7-490b-835f-7ea5d7f799e2', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'5d172b79-2b76-4ba4-9d9b-84425c04f0da', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'31609982-5c50-4784-9406-9fde542e3500', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'92d76ff2-f29f-430a-8bd5-aac95b189019', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'7aba27c5-71ef-4fe7-8a3f-ae76ab361d4e', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'a82324f0-d67c-459f-ab66-b3724ab6884b', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'3c9c6261-1059-47ec-afcd-b89f49975e89', NULL, N'', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'81a77bdb-f751-4257-90e1-b8d8886c363f', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'5ab78362-d88a-481a-8b86-bb544db21ae0', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'359871b8-64fb-4fc5-95d6-be2fb32a4172', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'e816bc12-d4a3-4872-9ae7-c4d2a7039386', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'84360cd2-696a-4ed2-ba64-c518d2e9006b', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'2fa8d912-8b99-4e9b-8451-cd0ab744e315', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'0147faaa-5318-4985-b272-cdbdadbd7826', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'e59f5d1a-163e-4b8d-84b6-cf4c6a425632', NULL, N'', N'Hình thức thử 08c48697')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'34369aab-719e-45db-a593-d4329bebbc2f', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'e8345d6f-2fa3-45de-8528-dcd31de68686', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'24a9bca5-ca3f-401c-8828-f3cf9fc5fc4c', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'26879224-5e4d-4f46-85d8-f54b01129011', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'89cb0f7f-2f93-4f17-9e88-fb3ead19ee43', NULL, N'Người ký minh họa', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'38f68ab2-3f3d-4355-bb73-fbae3d781731', NULL, N'', N'Điện tử')
GO
INSERT [dbo].[OutgoingDetails] ([DocumentId], [RelatedIncomingId], [ExpectedSigner], [Channel]) VALUES (N'2e2b8495-2982-40c5-8a12-fe023102161e', NULL, N'', N'Điện tử')
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'c3ad2094-6e0d-4f00-bc13-1e27c64d58f9', N'1067d1b0-885d-4cc3-9416-a98a5be2af20', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 0, 16, CAST(N'2026-10-31T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-18T18:04:26.2525539' AS DateTime2), NULL, N'', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'2fe6aa59-5bcf-43e7-9dcc-2007c3a42522', N'4ee0a6c8-b408-48a4-96bb-afe8015d0df4', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'122ff69d-2697-4384-880a-4745614db7d9', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 0, 37, CAST(N'2026-10-10T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T18:04:26.2525539' AS DateTime2), NULL, N'', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'd96a598e-d7ab-4a4e-ad23-247ba461cba3', N'6d50b5f6-9570-4bd7-ada3-0a6f7928237f', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'e3ceddcd-23fa-469d-8517-04748683763a', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 3, 100, CAST(N'2026-10-28T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T18:04:26.2525539' AS DateTime2), CAST(N'2026-10-29T08:04:26.2525539' AS DateTime2), N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'095809d3-ae34-4f00-9cbb-26922acf9ad8', N'19afa379-ef9d-488c-8b11-b185a04193cd', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 3, 100, CAST(N'2026-10-27T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-16T18:04:26.2525539' AS DateTime2), CAST(N'2026-10-28T08:04:26.2525539' AS DateTime2), N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'e906934c-ef78-40ea-8ad5-3305e2930351', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Chủ trì nghiệm thu giao diện', 1, 3, 100, CAST(N'2026-11-16T10:04:58.8008282' AS DateTime2), CAST(N'2026-11-21T16:59:59.0000000' AS DateTime2), CAST(N'2026-11-16T10:05:28.1741877' AS DateTime2), N'Đã bổ sung đủ số liệu', NULL, N'Bổ sung căn cứ gia hạn', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'7d81aabd-ff88-439c-9186-3aa3c7114a5f', N'71fa4f66-8647-4cf9-ae2c-7c8bee612f36', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'122ff69d-2697-4384-880a-4745614db7d9', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 3, 100, CAST(N'2026-11-03T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T18:04:26.2525539' AS DateTime2), CAST(N'2026-11-04T08:04:26.2525539' AS DateTime2), N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'a7d91756-e2aa-4280-9b76-3e66918f7f3d', N'685623f0-92c3-4bb9-82d5-107dee29b8df', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 2, 32, CAST(N'2026-10-15T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-16T18:04:26.2525539' AS DateTime2), NULL, N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'90c936f9-d53c-4198-aef2-3fe37ac29282', N'86c91a3b-e090-4dd9-b833-8e83f9454489', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'071e045d-ba56-44b6-a9c1-d1ff224e3e4f', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 1, 38, CAST(N'2026-10-09T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-16T18:04:26.2525539' AS DateTime2), NULL, N'', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'ce9ebbd2-98d4-442a-a38b-414b00666ee3', N'c3aa3717-c372-4047-bd67-834cbd08768b', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 2, 4, CAST(N'2026-11-12T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-18T18:04:26.2525539' AS DateTime2), NULL, N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'44299ff6-3ec0-4beb-b73e-57b3f0f71ac1', N'72adf1c4-79e8-4072-943e-962f85bd68fc', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'e3ceddcd-23fa-469d-8517-04748683763a', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 2, 39, CAST(N'2026-10-08T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-17T18:04:26.2525539' AS DateTime2), NULL, N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'fe564bdc-839d-468d-a422-5dd33091b5db', N'a0f1a0b9-fcc9-4a47-8cc8-d8ff4ad15d5e', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'122ff69d-2697-4384-880a-4745614db7d9', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 0, 9, CAST(N'2026-11-07T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-17T18:04:26.2525539' AS DateTime2), NULL, N'', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'b3df6409-50c9-430f-a4b5-8934ef570dc4', N'1fa6b1d9-a6a8-495f-a666-464f18592b6f', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'122ff69d-2697-4384-880a-4745614db7d9', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 3, 100, CAST(N'2026-11-11T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-19T18:04:26.2525539' AS DateTime2), CAST(N'2026-11-12T08:04:26.2525539' AS DateTime2), N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'75b006ec-7f5e-4c9f-b276-908a46fe8f84', N'5b19116e-25ac-4778-8067-c138f5c8eb0b', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'e3ceddcd-23fa-469d-8517-04748683763a', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 0, 23, CAST(N'2026-10-24T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-19T18:04:26.2525539' AS DateTime2), NULL, N'', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'5f1f481d-f807-47cc-b45f-924b5b297e5a', N'44efe2b5-67a1-4fe4-9f73-5e24df9b3906', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 3, 100, CAST(N'2026-11-04T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-14T18:04:26.2525539' AS DateTime2), CAST(N'2026-11-05T08:04:26.2525539' AS DateTime2), N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'797299b6-344a-4b14-876f-970765feb1d5', N'c7348fdb-01b8-4660-afe7-1bd5a076fd98', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'071e045d-ba56-44b6-a9c1-d1ff224e3e4f', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 1, 10, CAST(N'2026-11-06T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-18T18:04:26.2525539' AS DateTime2), NULL, N'', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'9d122511-9cf9-45a4-958f-972190ef1772', N'2f64041e-621e-4d4b-a017-88c876c44794', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'e3ceddcd-23fa-469d-8517-04748683763a', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 1, 31, CAST(N'2026-10-16T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T18:04:26.2525539' AS DateTime2), NULL, N'', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'94728ecc-f634-4d53-96da-a20a0e26a352', N'4c527edd-5fbf-4fe5-b396-c4ef25af56fb', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'071e045d-ba56-44b6-a9c1-d1ff224e3e4f', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 0, 30, CAST(N'2026-10-17T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-14T18:04:26.2525539' AS DateTime2), NULL, N'', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'f678ea32-690e-4226-822f-acce9a87630c', N'd1bcd859-77cd-418f-9a01-acc15c12c251', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'e3ceddcd-23fa-469d-8517-04748683763a', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 1, 3, CAST(N'2026-11-13T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-17T18:04:26.2525539' AS DateTime2), NULL, N'', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'a4cfd330-c222-48e2-b2a8-af9396189cda', N'a6214459-6807-4e0b-aa1a-943cdad69c8d', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'071e045d-ba56-44b6-a9c1-d1ff224e3e4f', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 3, 100, CAST(N'2026-11-10T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-14T18:04:26.2525539' AS DateTime2), CAST(N'2026-11-11T08:04:26.2525539' AS DateTime2), N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'b9b4131f-886b-4f81-9b04-be6944f72f55', N'4fd406bd-f820-4f16-9cc5-6de0693b970b', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'e3ceddcd-23fa-469d-8517-04748683763a', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 2, 11, CAST(N'2026-11-05T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-19T18:04:26.2525539' AS DateTime2), NULL, N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'48bdc472-06c6-4013-9076-c4a82f7a93f8', N'5ee9b41b-3a77-4984-ba4b-7b071839081d', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'122ff69d-2697-4384-880a-4745614db7d9', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 1, 17, CAST(N'2026-10-30T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-19T18:04:26.2525539' AS DateTime2), NULL, N'', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'99576ada-9284-4767-abce-cbfcbe76d8d1', N'c2d0cd67-185b-4f43-b40c-454c31d68475', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 1, 24, CAST(N'2026-10-23T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-14T18:04:26.2525539' AS DateTime2), NULL, N'', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'bfea3ed2-6c9e-402f-8fdf-d0faab7cf820', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Chủ trì nghiệm thu giao diện', 1, 3, 100, CAST(N'2026-11-17T14:23:05.1646400' AS DateTime2), CAST(N'2026-11-22T16:59:59.0000000' AS DateTime2), CAST(N'2026-11-17T14:23:38.6795696' AS DateTime2), N'Đã bổ sung đủ số liệu', NULL, N'Bổ sung căn cứ gia hạn', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'76eac2a1-4294-422a-857a-d2329a880b0e', N'84e8bffb-7a38-4f1c-8ac8-64a361353981', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'071e045d-ba56-44b6-a9c1-d1ff224e3e4f', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 2, 18, CAST(N'2026-10-29T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-14T18:04:26.2525539' AS DateTime2), NULL, N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'0d0dcf95-09bf-482a-a867-d27a5778a953', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'8f3900ab-446e-4be8-baae-cb784761ff5a', N'c0150f53-3364-4940-8244-f8d71f16385a', N'Chủ trì nghiệm thu giao diện', 1, 3, 100, CAST(N'2026-11-16T11:47:28.8985302' AS DateTime2), CAST(N'2026-11-21T16:59:59.0000000' AS DateTime2), CAST(N'2026-11-16T11:47:36.8189387' AS DateTime2), N'Đã bổ sung đủ số liệu', NULL, N'Bổ sung căn cứ gia hạn', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'ea87e795-18ae-4930-861c-d85b5fcd0381', N'6eff97ae-bd8f-4413-ab4b-f5fcc1d3e6d1', N'd3ef2596-38fb-4b23-a147-2f21185746f4', N'e3ceddcd-23fa-469d-8517-04748683763a', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 3, 100, CAST(N'2026-10-20T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-17T18:04:26.2525539' AS DateTime2), CAST(N'2026-10-21T08:04:26.2525539' AS DateTime2), N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'eef48cb5-91c8-4e73-a7da-dfef834532f2', N'dea44cf1-00ce-4584-a1f5-75db895f2e5f', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'122ff69d-2697-4384-880a-4745614db7d9', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 2, 25, CAST(N'2026-10-22T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-15T18:04:26.2525539' AS DateTime2), NULL, N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'61b9bff0-72c7-4c12-8d24-eac0a42187d1', N'8fe5067b-b327-4270-bbb9-443862da894e', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'071e045d-ba56-44b6-a9c1-d1ff224e3e4f', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 3, 100, CAST(N'2026-10-21T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-16T18:04:26.2525539' AS DateTime2), CAST(N'2026-10-22T08:04:26.2525539' AS DateTime2), N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'6fce6729-565b-4f4d-87af-eed2759d2251', N'5a9707aa-7530-497e-8880-9f0e140539c1', N'5272e51b-abf9-4b8d-941b-9edf70b26b8d', N'122ff69d-2697-4384-880a-4745614db7d9', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 3, 100, CAST(N'2026-10-14T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-17T18:04:26.2525539' AS DateTime2), CAST(N'2026-10-15T08:04:26.2525539' AS DateTime2), N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'305f302f-91a1-4155-bd19-f605b3ad6478', N'3406dfe2-4ddf-4706-8b08-78ce9b9ea738', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'071e045d-ba56-44b6-a9c1-d1ff224e3e4f', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 0, 2, CAST(N'2026-11-14T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-16T18:04:26.2525539' AS DateTime2), NULL, N'', NULL, N'', NULL)
GO
INSERT [dbo].[WorkItems] ([Id], [DocumentId], [AssigneeId], [AssignedById], [Instruction], [IsLead], [Status], [Progress], [AssignedUtc], [DueUtc], [CompletedUtc], [Result], [RequestedDueUtc], [ExtensionReason], [ParentId]) VALUES (N'aadc4fbc-86a9-4da0-a2f5-fe9049fa706d', N'e67f04b8-66b1-4e0b-926e-e5182ca70a87', N'0852cedb-c530-4326-943a-43dec8c0a7fa', N'071e045d-ba56-44b6-a9c1-d1ff224e3e4f', N'Rà soát nội dung và gửi báo cáo kết quả.', 1, 3, 100, CAST(N'2026-10-13T12:04:26.2525539' AS DateTime2), CAST(N'2026-11-18T18:04:26.2525539' AS DateTime2), CAST(N'2026-10-14T08:04:26.2525539' AS DateTime2), N'Đã hoàn tất rà soát dữ liệu mẫu.', NULL, N'', NULL)
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'bdb994fb-23b8-4974-a012-8747a61c74ed', N'c3ad2094-6e0d-4f00-bc13-1e27c64d58f9', CAST(N'2026-11-17' AS Date), N'due')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'c05598cc-ab6e-465e-9de5-66b0978a0a3f', N'2fe6aa59-5bcf-43e7-9dcc-2007c3a42522', CAST(N'2026-11-16' AS Date), N'overdue')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'17162a9c-52c9-42bb-8b03-f3800d2714a5', N'2fe6aa59-5bcf-43e7-9dcc-2007c3a42522', CAST(N'2026-11-17' AS Date), N'overdue')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'ffe5b5b4-5105-46bb-a5ab-21b2cfb236e0', N'a7d91756-e2aa-4280-9b76-3e66918f7f3d', CAST(N'2026-11-16' AS Date), N'due')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'343431b0-b2c4-4d44-813b-56a2b5cd70d8', N'a7d91756-e2aa-4280-9b76-3e66918f7f3d', CAST(N'2026-11-17' AS Date), N'overdue')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'0b3fbae0-9870-42ba-ac77-e7624cc41934', N'90c936f9-d53c-4198-aef2-3fe37ac29282', CAST(N'2026-11-16' AS Date), N'due')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'425029ba-806e-4142-a3aa-589caf10e306', N'90c936f9-d53c-4198-aef2-3fe37ac29282', CAST(N'2026-11-17' AS Date), N'overdue')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'480afcf9-c22e-4674-8184-60dac4c89219', N'ce9ebbd2-98d4-442a-a38b-414b00666ee3', CAST(N'2026-11-17' AS Date), N'due')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'0a8c73b5-0654-4974-973f-144fe1c3565b', N'44299ff6-3ec0-4beb-b73e-57b3f0f71ac1', CAST(N'2026-11-16' AS Date), N'due')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'd907cd31-508f-4a3c-a102-d7b8a3d2ab61', N'44299ff6-3ec0-4beb-b73e-57b3f0f71ac1', CAST(N'2026-11-17' AS Date), N'due')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'c47d8128-f16f-4ea8-a756-0a83da502e74', N'fe564bdc-839d-468d-a422-5dd33091b5db', CAST(N'2026-11-16' AS Date), N'due')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'b1393042-ea0c-40dc-945e-5a4e241bb6f0', N'fe564bdc-839d-468d-a422-5dd33091b5db', CAST(N'2026-11-17' AS Date), N'due')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'db088f4f-6437-4117-a5ce-6e6a5573b921', N'797299b6-344a-4b14-876f-970765feb1d5', CAST(N'2026-11-17' AS Date), N'due')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'140bb09f-fa44-433b-954b-489e07b33ffb', N'9d122511-9cf9-45a4-958f-972190ef1772', CAST(N'2026-11-16' AS Date), N'overdue')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'a760b34b-72d6-4b2a-8512-b8703eae3691', N'9d122511-9cf9-45a4-958f-972190ef1772', CAST(N'2026-11-17' AS Date), N'overdue')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'0568ba97-1a9c-41f2-a0cb-6daaa669899f', N'94728ecc-f634-4d53-96da-a20a0e26a352', CAST(N'2026-11-16' AS Date), N'overdue')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'e61b650f-1d60-41d7-afb4-2d479071f235', N'94728ecc-f634-4d53-96da-a20a0e26a352', CAST(N'2026-11-17' AS Date), N'overdue')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'fb022858-1d1a-4be1-abde-1842ca052ca1', N'f678ea32-690e-4226-822f-acce9a87630c', CAST(N'2026-11-16' AS Date), N'due')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'88fe6f9e-accc-47e9-90f9-8725a5ce860a', N'f678ea32-690e-4226-822f-acce9a87630c', CAST(N'2026-11-17' AS Date), N'due')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'1b6e1a03-e751-4824-8343-080631d4903f', N'99576ada-9284-4767-abce-cbfcbe76d8d1', CAST(N'2026-11-16' AS Date), N'overdue')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'053985c2-e6db-4e5e-87cf-126ecc8e25ad', N'99576ada-9284-4767-abce-cbfcbe76d8d1', CAST(N'2026-11-17' AS Date), N'overdue')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'c0fc7617-c0aa-41e6-a7da-148f2ac1c37b', N'76eac2a1-4294-422a-857a-d2329a880b0e', CAST(N'2026-11-16' AS Date), N'overdue')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'9ad3a206-b58a-4481-a968-6b1cb1d2c98e', N'76eac2a1-4294-422a-857a-d2329a880b0e', CAST(N'2026-11-17' AS Date), N'overdue')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'b916c6d0-1a0f-4390-8371-130e063099dc', N'eef48cb5-91c8-4e73-a7da-dfef834532f2', CAST(N'2026-11-16' AS Date), N'overdue')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'08f34348-40d1-450d-8911-9ec18c7ae156', N'eef48cb5-91c8-4e73-a7da-dfef834532f2', CAST(N'2026-11-17' AS Date), N'overdue')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'0fd260d8-32dc-4527-a5d4-557fcf81e31d', N'305f302f-91a1-4155-bd19-f605b3ad6478', CAST(N'2026-11-16' AS Date), N'due')
GO
INSERT [dbo].[Reminders] ([Id], [WorkItemId], [Day], [Kind]) VALUES (N'aa9e8773-fdc1-4fd1-b6d2-3849cf4e1111', N'305f302f-91a1-4155-bd19-f605b3ad6478', CAST(N'2026-11-17' AS Date), N'overdue')
GO
INSERT [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20261028151009_InitialSqlServer', N'10.0.13')
GO
INSERT [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20261028151352_ExplicitApplicationKeys', N'10.0.13')
GO
INSERT [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20261028152618_ArchiveStateAndWorkHierarchy', N'10.0.13')
GO
INSERT [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20261029084939_ConfigurableClassifications', N'10.0.13')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'17868855-33ae-4f20-8738-007a884b8ac7', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:48:01.7848295' AS DateTime2), N'Lưu trữ', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Archived; phiên bản: 7', 1, N'783030508ea1dfda20f915353bc63fce')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'976f1ac4-98a3-43dc-a3b2-00c7ab286045', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:33.7840208' AS DateTime2), N'Cập nhật tiến độ', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: Processing; phiên bản: 2', 1, N'dd0da608c425a9a01b92052886a03986')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'03848636-49a5-487a-8bcd-0135de4e2056', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T10:06:59.0268518' AS DateTime2), N'Cập nhật danh mục', N'Tag', N'new', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'e5bb8d94-a88e-4dfa-98ce-02197e18c7d9', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:33.0650924' AS DateTime2), N'Cập nhật phiên bản', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Draft; phiên bản: 5', 1, N'1516d7b343d5fa2eaacd0576e6b7fbf8')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'05f44a0a-37bd-4441-863a-03646db12356', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:24:50.9106499' AS DateTime2), N'Ghi nhận đã gửi', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Issued; phiên bản: 7', 1, N'1487027a34f3ba852773208e264a3a78')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'f6010f13-65f7-4d44-8892-09fbbbbecaf4', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-17T14:24:21.2334911' AS DateTime2), N'Từ chối', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Rejected; phiên bản: 2', 1, N'afc5a2f0f4b817e32f10cc4b37c70082')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'418be039-5d2e-4c5f-ae16-0a1b58084423', N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-11-16T10:05:32.9217208' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'cacb1cb6-8399-43f5-9085-0a38f42fa475', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-16T11:48:04.0734605' AS DateTime2), N'Mở lại hồ sơ', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Recalled; phiên bản: 7', 1, N'c152327cfa3192cebf5b3bdfcb011189')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'fe320d6e-26c2-4c2e-8705-0cb1fa4caf69', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:25:01.2303304' AS DateTime2), N'Thu hồi', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Recalled; phiên bản: 7', 1, N'4bf66420a583ae76a709e5496ba5bce2')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'b4950990-c45d-43c3-a0de-0e0d2eef8a81', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:07.1517768' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Draft; phiên bản: 2', 1, N'b39ea6a9a9d7119e9e55ee2c2286f3ab')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'184d2ff5-7c6b-4ffd-8a1a-11af00ecf8a4', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:06:12.1283947' AS DateTime2), N'Cập nhật phiên bản', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Draft; phiên bản: 5', 1, N'2c0cb00264c0ea6276b92e5eed6f0c96')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'110a2c17-e188-4fb9-99aa-124501812cbb', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T10:06:57.5510721' AS DateTime2), N'Cập nhật danh mục', N'Position', N'new', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'8aedb4d6-9faa-4969-b4f8-14b73bedaf7e', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:22:58.0213775' AS DateTime2), N'Đọc tệp', N'Attachment', N'7cf31e0d-2f99-49da-b4aa-b4bd84584035', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'637507bb-3a05-41bd-a116-15b035c2799a', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:47:35.6689220' AS DateTime2), N'Yêu cầu bổ sung', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: Processing; phiên bản: 2', 1, N'c2fd43820358c343f66448a7055f5dc2')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'5c3a6879-102b-43fb-b8ba-15fd9e853f3a', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-17T14:24:47.3878468' AS DateTime2), N'Phê duyệt', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Approved; phiên bản: 7', 1, N'8817d79b27c0743409e31cad4d31dc4e')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'cea7b23a-f77e-4917-83fd-1753d9359b85', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T10:06:50.5337414' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'9ed67451-d168-477a-9e49-185a8e320d8e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:46.7250495' AS DateTime2), N'Thêm nơi nhận', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Draft; phiên bản: 2', 1, N'c381156a94c3307d0ca14fcdd561aba4')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'4ad12316-5e9e-4d66-8cd3-1902dc434660', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T11:48:16.8271185' AS DateTime2), N'Cập nhật danh mục', N'Organization', N'new', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'24c8d23e-e684-46e0-9d9e-19c26e33922f', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:06:47.2516790' AS DateTime2), N'Lưu trữ', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Archived; phiên bản: 7', 1, N'c916bfbda79a21d4ef07ac67ef992c40')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'77c49236-b4de-43ac-8778-1aba90f69e9c', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:19.2447803' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'50332cd3-6eea-4430-a1c6-1b9d4aef5e93', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:30.4878147' AS DateTime2), N'Tiếp nhận công việc', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: Processing; phiên bản: 2', 1, N'2c5f6ea5b1275fc3a6c5b227a8204d3d')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'593fd3ee-83c2-47da-8c53-1e5aeaf5e520', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:22:21.0804420' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'b9d14bb6-19db-48e2-a360-1ef35949745c', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:23:24.7931423' AS DateTime2), N'Cập nhật tiến độ', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: Processing; phiên bản: 2', 1, N'5930efb1e4c6fb0af5b93758f7107418')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'9ccad7bf-3f8d-4e55-891a-1f180f20c576', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-17T14:22:30.8312154' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'80b68811-63e0-491a-b7d7-1f2c13c04f5b', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:24:58.2472614' AS DateTime2), N'Lưu trữ', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Archived; phiên bản: 7', 1, N'bac1f31d35947e8eae51e89214462484')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'c613a0b7-6cab-47fb-8d2c-21f1cd71756f', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:47:59.7242442' AS DateTime2), N'Ghi nhận đã gửi', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Issued; phiên bản: 7', 1, N'b84c0d80571f5e3b3b35a5cb7801dbba')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'bcb38b66-5454-431c-b709-222380679bce', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T10:07:13.3654059' AS DateTime2), N'Tạo tài khoản', N'User', N'766d5e25-a963-4b85-99aa-a3a47a437e48', N'Vai trò ReadOnly; hoạt động True', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'37228edc-d49f-4e58-9e13-22d1fcd0384f', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:06:37.5094208' AS DateTime2), N'Lưu trữ', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Archived; phiên bản: 7', 1, N'a35279d6097d78db81a7b30a88b4b39b')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'52a2fce7-300e-4e8f-9dac-24a2d38cda06', N'e3dc7b49-0d39-4ae6-882d-58a04932cccf', CAST(N'2026-11-16T10:05:36.3922151' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'f9dc956a-2645-4d77-b5d6-24b70984dcbd', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:06:02.3304555' AS DateTime2), N'Cập nhật phiên bản', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Draft; phiên bản: 3', 1, N'fd503c1149da96c15c4855b49de06054')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'd9dbba15-3288-4b92-b139-25563df5d575', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:45.2960157' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Draft; phiên bản: 2', 1, N'4a410d62328c0bf9afaf65928f06cade')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'77605cc4-354c-4fd5-9eab-29927148bd56', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:26.3720660' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Draft; phiên bản: 4', 1, N'f9694da168c4a5fc00c2f78ebf94b441')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'5d6a665f-3904-4eb6-bccc-29992a43a22a', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:06:30.0198731' AS DateTime2), N'Cấp số và phát hành', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Issued; phiên bản: 7', 1, N'be96d0b8a3d6a43f5f58a22aa9ae69a1')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'f00e12f8-7e70-4076-bc53-2afb555cc932', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:44.9056041' AS DateTime2), N'Tạo bản nháp', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Draft; phiên bản: 1', 1, N'057100d230422d01e6a5f5c035f39b21')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'864ea531-4cee-4f89-ab84-2b4a06f132e0', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:45.3839120' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Draft; phiên bản: 2', 1, N'042505aed6c4cf66a43f936f8e94b469')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a132e7fe-96fa-435d-a6f5-2b5a13c40dd2', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:23:35.7440675' AS DateTime2), N'Nộp kết quả', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: ResultSubmitted; phiên bản: 2', 1, N'f88eebd83e6859e88c5e5ff8c470a115')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'71791f58-31a4-47ef-9b9e-2cc1b353b0ff', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:04:46.2932189' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a320f1f8-cc57-42da-904f-2ded60ba3503', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:47:33.1389456' AS DateTime2), N'Duyệt gia hạn', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: Processing; phiên bản: 2', 1, N'f19f571328c8b9bb4294d4b9b6a8e267')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'6cc455ab-e586-457a-89cc-2eb5c3c054f3', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:54.8454669' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Draft; phiên bản: 6', 1, N'2c897f4b952cd38f20390ed4549a6c98')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'97aaa449-8994-4ea5-adaf-3009ba126180', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T10:04:26.6447406' AS DateTime2), N'Khởi tạo dữ liệu demo', N'System', N'', N'70 công văn, 12 tài khoản giả lập', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'77d18c12-0a3c-4ca6-a51f-317345331211', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:04:43.3875592' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'fe6d4c98-cef5-4271-a042-3279c0f4bea3', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:47:28.9001278' AS DateTime2), N'Phân công xử lý', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: Assigned; phiên bản: 2', 1, N'035a5e9f97742c749e1e7caf6c2cd27a')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'64d049a3-3a52-43c2-a914-32a2672bad42', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T10:06:56.1117619' AS DateTime2), N'Cập nhật danh mục', N'Channel', N'new', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'2467bdac-5395-48f9-8336-3306ec5f8364', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T10:07:00.3924545' AS DateTime2), N'Cập nhật danh mục', N'Organization', N'new', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'e1043a75-a2f4-4b85-aa4e-349d0f696fae', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:06:17.7558810' AS DateTime2), N'Phê duyệt', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: PendingApproval; phiên bản: 6', 1, N'02df20de63e0e27e7a6b0c1e895c5e7d')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'e4a2cf62-4afa-48a8-ba6d-35dd3e2bb173', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-16T11:47:42.0195734' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'81c2b611-4606-47a3-b82c-382cde3d796f', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:05:23.3167623' AS DateTime2), N'Yêu cầu bổ sung', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: Processing; phiên bản: 2', 1, N'61fef5ec2a1d2c39c37a297cd8066991')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a3729bdd-446a-47cd-be1f-3a753f9cc2f0', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:23:27.1032323' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: Processing; phiên bản: 2', 1, N'67ef60fd8d187e4484316ffa25006e27')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'be39438d-3a78-41ec-99dd-3b307aaa56bc', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T11:48:12.4716015' AS DateTime2), N'Cập nhật danh mục', N'Channel', N'new', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'e33b6fc3-a9b7-454a-93c7-3b9c1ec0a57f', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:24:55.5787559' AS DateTime2), N'Ghi nhận đã gửi', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Issued; phiên bản: 7', 1, N'a844458baf07003327118382e24b1a1c')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'6b1c0458-b3f6-487f-8f8f-3ce7c107324f', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:48:05.7465166' AS DateTime2), N'Xuất Excel', N'Report', N'', N'68 dòng trong phạm vi quyền', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'6abaa6f2-2a4b-4b87-96e9-3ed9311cd6f2', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:06:26.2198989' AS DateTime2), N'Phê duyệt', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: PendingApproval; phiên bản: 7', 1, N'7b95a7ee93197ec90744413139121941')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'dba79b0a-1d4c-49d4-b0c3-4030eb6280be', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:07:08.4992123' AS DateTime2), N'Cập nhật phiên bản', N'Document', N'e59f5d1a-163e-4b8d-84b6-cf4c6a425632', N'Trạng thái: Draft; phiên bản: 3', 1, N'70dcbf654f69ad2ef05720f3dfb24a47')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'68ddadd9-3b6f-458a-81cb-4122b6318e45', N'0af9d78e-ed85-4c7f-9f14-a688d1e9518e', CAST(N'2026-11-16T11:48:26.4829615' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'4a679f3a-8ea4-407c-ba62-4195b27e4fa4', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:43.2618880' AS DateTime2), N'Tạo bản nháp', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Draft; phiên bản: 1', 1, N'878e99f321a4a24482aa8f88a1f5bedf')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'0f35559a-07c5-4efd-8652-4252274999ca', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:48:04.9369616' AS DateTime2), N'Lưu trữ', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Archived; phiên bản: 7', 1, N'1d0a3f5a39fbe84e0b2935cfe94aff79')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'330eebc7-ea5c-435c-bfc4-432a4438a3cb', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:48:18.0259290' AS DateTime2), N'Tạo bản nháp', N'Document', N'238a66df-7577-407b-910d-2712d1fd82c1', N'Trạng thái: Draft; phiên bản: 1', 1, N'aeff442cb12da77aa4206fc925829e37')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a567fee3-b857-4a35-b311-43f72aea65bc', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:20.6960552' AS DateTime2), N'Nộp kết quả', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: ResultSubmitted; phiên bản: 2', 1, N'd25ea91ac5d8c372305933e5d0596518')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'dc1347ae-5850-49e1-8dfd-44956c92e296', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-17T14:24:30.0229117' AS DateTime2), N'Yêu cầu chỉnh sửa', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: ChangesRequested; phiên bản: 4', 1, N'6ca39b0dd5c1c38fb3a5975789c6bfc0')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'9d6ba402-fcff-4438-a4e2-48b130030a88', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T11:48:06.9889722' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'd86e25a7-053a-4771-b871-4925758929d1', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:02.6313675' AS DateTime2), N'Tiếp nhận công việc', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: Processing; phiên bản: 2', 1, N'd683fbfc5eb707de67b998fc5563db1c')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'd1c3b8c3-4704-4e66-8e1b-4a8003b14f5f', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:47:37.4386740' AS DateTime2), N'Lưu trữ', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: Archived; phiên bản: 2', 1, N'a82aca0cb525e53dcbba8a5973983bd9')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'2f8d6c6d-c2fe-48ee-9741-4bd2bb2b4928', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:06:24.1025844' AS DateTime2), N'Trình phê duyệt', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: PendingApproval; phiên bản: 7', 1, N'63efb927f74df516b8fa2ebeb148dce3')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'4705bdeb-54fe-47ed-96df-4c30e3020e20', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:05.1894833' AS DateTime2), N'Xin gia hạn', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: Processing; phiên bản: 2', 1, N'da3d2614e06dfb5b452c75b6f57bebed')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'224deeaa-0ab6-47fe-b72a-4da6ee9e19ed', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-16T10:06:45.4102734' AS DateTime2), N'Mở lại hồ sơ', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Recalled; phiên bản: 7', 1, N'eaae942ff1cc6753e4b97bb17f59364d')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'e3350ed7-01d1-44ee-bb68-4f246ec22507', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-17T14:23:05.1663962' AS DateTime2), N'Phân công xử lý', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: Assigned; phiên bản: 2', 1, N'dfc00ce8384d6309daa32efb2914d4ef')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'6810d520-bfd6-4d07-b7a2-53a4f2c351d4', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:23:19.4050565' AS DateTime2), N'Xin gia hạn', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: Processing; phiên bản: 2', 1, N'a718c26e452e5c27020618e074a91f8b')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'1d18d404-0ef6-4d29-8d87-55cb200e852c', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-17T14:23:41.8752969' AS DateTime2), N'Lưu trữ', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: Archived; phiên bản: 2', 1, N'7cea91f64514d1c225869605cb708e70')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'c747a597-a30e-4328-95fd-599337bbe7aa', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:22:50.1027644' AS DateTime2), N'Tạo bản nháp', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: Draft; phiên bản: 1', 1, N'0026ac81733e15f757d8bf924f822d69')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'38a4b54a-781d-47ab-944a-59be639a4086', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:47:55.8695734' AS DateTime2), N'Phê duyệt', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: PendingApproval; phiên bản: 6', 1, N'508708e67502977bdc842a306071829d')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'fb17f295-960b-498d-8e63-5a0749f5fb1f', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:16.0375217' AS DateTime2), N'Cập nhật tiến độ', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: Processing; phiên bản: 2', 1, N'4829e34b60a318d57575408ec34fc98c')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'7463f10c-8631-4191-8b49-5a3a72795a78', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:06:08.3050590' AS DateTime2), N'Yêu cầu chỉnh sửa', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: ChangesRequested; phiên bản: 4', 1, N'6add44e6281826192700f96cd6fb31dc')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'c637d641-9525-4986-aefd-5a8ea6c99f49', N'e3dc7b49-0d39-4ae6-882d-58a04932cccf', CAST(N'2026-11-16T11:47:40.5266309' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'e938bfd7-0e9d-427a-b2a8-5abc30e6afcd', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T11:48:25.4541064' AS DateTime2), N'Tạo tài khoản', N'User', N'0af9d78e-ed85-4c7f-9f14-a688d1e9518e', N'Vai trò ReadOnly; hoạt động True', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'488993b5-7f02-4b22-bca3-5cb8f52de54d', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:06:48.8833239' AS DateTime2), N'Xuất Excel', N'Report', N'', N'66 dòng trong phạm vi quyền', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'45a02cf6-6484-4aec-ad05-60ed60c53b24', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:53.1129051' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: Draft; phiên bản: 2', 1, N'c72f54f053fea2ee3ebcc5e6451fce4e')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'e5239053-47c6-4bfc-bf69-618df7a5615a', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:03.2082962' AS DateTime2), N'Tạo bản nháp', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Draft; phiên bản: 1', 1, N'f6d388e2eb82b6b6bfaeda4135c4435d')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'eb14985d-17e0-4705-a3aa-630107471e11', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:47.6783438' AS DateTime2), N'Thêm nơi nhận', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Draft; phiên bản: 2', 1, N'b2f22150b963f57654fd37eecf6097a4')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'00086b90-3f86-4e0b-8233-650224400652', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:06:33.0154934' AS DateTime2), N'Ghi nhận tiếp nhận', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Issued; phiên bản: 7', 1, N'8d3f4e2da42ea464dd66c22df1ff7b54')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'74832c41-32a4-460b-910d-65230eb1665e', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-17T14:23:17.0088390' AS DateTime2), N'Từ chối gia hạn', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: Processing; phiên bản: 2', 1, N'2005744d087334aa46e8c32bc6da8873')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'26f35755-4e8a-429c-a5e5-68e98e2d67cb', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:55.3553523' AS DateTime2), N'Trình phê duyệt', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: PendingApproval; phiên bản: 2', 1, N'de252c62e2381f0e44bde3517de81401')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'98aae36e-116f-49c9-a332-6abfacaa4c99', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:47:12.3132124' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'd582d46b-81d4-4697-b3ce-6ac6ffa1fb30', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:48:03.5196681' AS DateTime2), N'Lưu trữ', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Archived; phiên bản: 7', 1, N'fe3ac1ecccde4e16b0f1fd5f1ec199fe')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'39126535-4225-4c24-b763-6f1ee2f0747b', N'766d5e25-a963-4b85-99aa-a3a47a437e48', CAST(N'2026-11-16T10:07:19.4224882' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'af7b00b0-f288-44ca-99aa-7125119b6d66', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:48:00.7366462' AS DateTime2), N'Ghi nhận đã gửi', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Issued; phiên bản: 7', 1, N'59b2d2830c818df8b29fcbab1799cc08')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'b820db77-eaec-44ed-9b49-73ba2de4d638', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:32.5274772' AS DateTime2), N'Xin gia hạn', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: Processing; phiên bản: 2', 1, N'ae8736832e33b6bf9c436a6f2161876b')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'8da4e056-e77f-4353-ab98-751056d8e80f', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:51.3158156' AS DateTime2), N'Tạo bản nháp', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: Draft; phiên bản: 1', 1, N'935feffa266727c4ef041a9d2e1d190f')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'b7eef919-01ec-4afb-9c97-7b43851e4ff8', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:55.0570566' AS DateTime2), N'Đăng ký vào sổ', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: Registered; phiên bản: 2', 1, N'fb02c7ef3653ee6877db260ef261b73a')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'c5309fad-ea41-43d2-9d38-7b68c0d60d28', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:48:21.9840802' AS DateTime2), N'Cập nhật phiên bản', N'Document', N'238a66df-7577-407b-910d-2712d1fd82c1', N'Trạng thái: Draft; phiên bản: 3', 1, N'6469938dfc54204a549e2387204daa68')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'4ae7b5f0-87fd-434c-b60b-7c2849e4786f', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:36.2479349' AS DateTime2), N'Nộp kết quả', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: ResultSubmitted; phiên bản: 2', 1, N'48189948a47531b9b9afb1c19e56080a')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'f6fcb99b-94fa-41b7-8e6d-7c6959ebab39', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:57.0266145' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Draft; phiên bản: 7', 1, N'9dd7c5c11778a9ceb20aa1c1eed2887f')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a410d40c-2a44-473c-adbd-7c78397af313', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-16T10:06:20.0027382' AS DateTime2), N'Phê duyệt', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Approved; phiên bản: 6', 1, N'2a9827fa16bf9e26cc3edb5108019836')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'b0c4223f-c496-4375-a438-7cdb913f27c7', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:54.0521369' AS DateTime2), N'Cập nhật phiên bản', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Draft; phiên bản: 5', 1, N'dc04b3ff5187d6490bad2ec226612172')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'668eced2-6bcc-48a5-9405-7d296259889e', N'766d5e25-a963-4b85-99aa-a3a47a437e48', CAST(N'2026-11-16T10:07:14.5067230' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'c90a776c-9e03-4c57-a896-7dcf89ba098c', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T10:06:54.6277833' AS DateTime2), N'Cập nhật danh mục', N'AccessLevel', N'new', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'b83180f3-717e-459a-b2ae-7df99039aaa1', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:06:35.9141992' AS DateTime2), N'Ghi nhận tiếp nhận', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Issued; phiên bản: 7', 1, N'efbe5fdbe357370985e5a351187f7aea')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'e61c63e3-3d01-4b31-b92e-7ea9bcf52e12', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:25:06.3316997' AS DateTime2), N'Lưu trữ', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Archived; phiên bản: 7', 1, N'1d17c738a6421ed4f9a893f1781076c5')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'87521d89-b991-4be4-a73d-7feda4e6be0d', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:06:15.6051386' AS DateTime2), N'Trình phê duyệt', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: PendingApproval; phiên bản: 6', 1, N'7a0b478ceb7a8c3073e5e5fb7fb41d13')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'3b4f66c8-92e1-4d77-965f-80fc3db90f82', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:38.3848660' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'23a88a5b-b0f1-4a39-b563-81ab7fc81964', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:51.2874921' AS DateTime2), N'Thêm nơi nhận', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Draft; phiên bản: 2', 1, N'3754969a54fdb62dfb356bdf4a859ae0')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'088d56f7-961f-4c49-99a6-823a4586d20e', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-16T11:48:02.3124654' AS DateTime2), N'Mở lại hồ sơ', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Issued; phiên bản: 7', 1, N'fd7110d4de407069576f0feb66843d63')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'1c4f7b36-1e7f-4e73-868a-832b67024ca3', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-16T10:06:28.3742214' AS DateTime2), N'Phê duyệt', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Approved; phiên bản: 7', 1, N'1c019ed9cb14a0dfda2c4b54cbbd9bec')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'f98d7505-4795-4418-b550-835f46fbfb4a', N'0af9d78e-ed85-4c7f-9f14-a688d1e9518e', CAST(N'2026-11-16T11:48:30.3926856' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'f72790d2-fea6-45ff-8a04-83b5654217f6', N'766d5e25-a963-4b85-99aa-a3a47a437e48', CAST(N'2026-11-16T10:07:17.5829133' AS DateTime2), N'Khôi phục mật khẩu', N'Account', N'766d5e25-a963-4b85-99aa-a3a47a437e48', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'190babda-3f27-4e3a-a5cc-84ea4ea135d6', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-16T11:47:56.5770599' AS DateTime2), N'Phê duyệt', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Approved; phiên bản: 6', 1, N'3973c1a0906d0aabd0dd322cf89d8012')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'96791cce-8db1-410f-895e-858058fc0294', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:47:50.3767231' AS DateTime2), N'Từ chối', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Rejected; phiên bản: 2', 1, N'c4dbca6324a7b9e9a6e1f3e897182520')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'd4cc1b33-561d-47e5-8e32-858f4374ea8e', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:10.7973699' AS DateTime2), N'Xin gia hạn', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: Processing; phiên bản: 2', 1, N'af1fee841568be7237bbb1c8d89d712e')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'023013f7-3e0b-49c0-8c61-86667951d71a', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:28.0159635' AS DateTime2), N'Trình phê duyệt', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: PendingApproval; phiên bản: 4', 1, N'50b2e2a0bb0a9c496dec30c267a2232c')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'ce96cf03-7148-4a6f-9a26-87b867070b02', N'anonymous', CAST(N'2026-11-16T10:07:17.0240490' AS DateTime2), N'Yêu cầu khôi phục mật khẩu', N'Account', N'766d5e25-a963-4b85-99aa-a3a47a437e48', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'e2cbd174-b431-485b-9f4e-88917df6aa12', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:06:13.7697305' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Draft; phiên bản: 6', 1, N'8d5d075a0d3126e08c2fb2e2369bc915')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'67ac6b6e-d0c4-4f56-8a90-8986d7e5b816', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:05:28.1746180' AS DateTime2), N'Xác nhận kết quả', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: Completed; phiên bản: 2', 1, N'0031bc220e7bfbaa43950cbc77a33b28')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'4fd55533-9d60-444e-802c-8ba21ee92420', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T11:48:09.5918777' AS DateTime2), N'Cập nhật danh mục', N'Urgency', N'new', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'5c7654a1-5208-4329-a1ca-8c0ea3505f77', N'anonymous', CAST(N'2026-11-16T11:48:28.3584281' AS DateTime2), N'Yêu cầu khôi phục mật khẩu', N'Account', N'0af9d78e-ed85-4c7f-9f14-a688d1e9518e', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'78e8acc8-6566-4435-8879-8c612013aa1d', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:47:36.8196518' AS DateTime2), N'Xác nhận kết quả', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: Completed; phiên bản: 2', 1, N'01d6c1e6a2bfc63c94e22b6ab9cc0f3d')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'bd42edae-b846-42dd-ab6e-8e346742f627', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-17T14:24:45.1457006' AS DateTime2), N'Phê duyệt', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: PendingApproval; phiên bản: 7', 1, N'cdb1e5f6a400c3d9a46a1355131d2d8c')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'88ef9957-8559-4b3e-ac12-8e7d52b36841', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:48:19.1530366' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'238a66df-7577-407b-910d-2712d1fd82c1', N'Trạng thái: Draft; phiên bản: 2', 1, N'50714012f1e5850e1f79bc45d4d19c89')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'38e32659-b595-4cfd-a058-8ee0af1f2785', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:07:01.8287629' AS DateTime2), N'Tạo bản nháp', N'Document', N'e59f5d1a-163e-4b8d-84b6-cf4c6a425632', N'Trạng thái: Draft; phiên bản: 1', 1, N'699474de75483a340a02b62845ec8514')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'8b6da946-978e-4598-a8d7-8f88470de321', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:06:04.1839930' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Draft; phiên bản: 4', 1, N'176a31ad2bfb877d8e5c658d993ea092')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'b6a97803-c7fc-4aad-a918-8fe0f13070b1', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-17T14:23:38.6801291' AS DateTime2), N'Xác nhận kết quả', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: Completed; phiên bản: 2', 1, N'c9ae0361ce44166355eb319cb200af63')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'227854ff-9b37-4680-b0c4-983dc272c923', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:24.5605176' AS DateTime2), N'Cập nhật phiên bản', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Draft; phiên bản: 3', 1, N'5fa9314e4f2fbec25dcb4734b9908119')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'1eab1ccd-2007-4ce8-b847-98b3c2a409ec', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-17T14:25:04.6525911' AS DateTime2), N'Mở lại hồ sơ', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Recalled; phiên bản: 7', 1, N'520d4c927e65b25d9c8d5eb9680e4559')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'40575d55-64fa-4a1e-b00d-9bde5a577856', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-17T14:23:22.2366180' AS DateTime2), N'Duyệt gia hạn', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: Processing; phiên bản: 2', 1, N'972c548c817e17394ffc4879bee6dbf0')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'22f2b025-3141-4c57-ba6d-9cf360e5f781', N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-11-17T14:23:44.3926940' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'fcf5e7ba-d0dd-46ab-8a14-9e9c973f16c7', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T11:48:15.3643169' AS DateTime2), N'Cập nhật danh mục', N'Tag', N'new', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'38e46bfa-80e5-4083-8a52-9f91d618e36e', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T11:48:13.9776499' AS DateTime2), N'Cập nhật danh mục', N'Position', N'new', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'bda4c886-8f03-4cdd-a4ab-9fd77e583666', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:47:59.0109126' AS DateTime2), N'Cấp số và phát hành', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Issued; phiên bản: 7', 1, N'a37539670f0718c741eb5b09fc00d78f')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'c9caed11-21bf-4069-a233-a222d9707651', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:47:27.1276770' AS DateTime2), N'Đăng ký vào sổ', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: Registered; phiên bản: 2', 1, N'65592269c73d896aa01d6096dc3d4e9c')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'6697e222-2bf6-479a-a43c-a43533f27045', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:48.3716141' AS DateTime2), N'Thêm nơi nhận', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Draft; phiên bản: 2', 1, N'34190ff96dbfe6a34b4b943ceed402a3')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'58615198-2654-414e-9faf-a6349df58fd5', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:47:52.9570334' AS DateTime2), N'Yêu cầu chỉnh sửa', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: ChangesRequested; phiên bản: 4', 1, N'16ab10e2c651656ece3478dceb97e4c5')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'8c0f8069-05f3-4c23-a8e9-a6d5daf8e569', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:07:04.1777074' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'e59f5d1a-163e-4b8d-84b6-cf4c6a425632', N'Trạng thái: Draft; phiên bản: 2', 1, N'c1757638bec4002904c4da19dee03b47')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'd1f12b3d-c66c-4303-bc3a-b2a04f2258ef', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:22:40.0529748' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'5b5cc5c0-d9cc-409a-b8e3-b314e1f6be43', N'0852cedb-c530-4326-943a-43dec8c0a7fa', CAST(N'2026-11-16T11:47:38.8897971' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'dcea3f91-de89-41f1-8516-b466bcc70b79', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:48:02.8386189' AS DateTime2), N'Thu hồi', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Recalled; phiên bản: 7', 1, N'5a187aed7069db732d91e94155faf0af')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'633f1d1e-d7d0-4241-a4e6-b64ec9854e09', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:06:21.8619840' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Draft; phiên bản: 7', 1, N'3326f2abbd1342950741d012d14eac18')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'541631e8-8884-40a3-9317-b6c9a665193f', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:06:41.7451762' AS DateTime2), N'Thu hồi', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Recalled; phiên bản: 7', 1, N'40116840b8c82f64d937bb3132e849d3')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a00cd820-6e2f-484b-ac2f-b711cf7fcf0c', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:25:07.9926807' AS DateTime2), N'Xuất Excel', N'Report', N'', N'70 dòng trong phạm vi quyền', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'4d8969a9-e578-41d7-a9b1-b7232898f59a', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:47:16.8426781' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'ef75171a-a0a7-4701-a810-b78a6e54a864', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-16T10:06:39.8133091' AS DateTime2), N'Mở lại hồ sơ', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Issued; phiên bản: 7', 1, N'f6555b1a64414c547d1a04c0eae989e2')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'6ba0612a-8edc-4319-b60b-b98926327296', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:47:23.1408457' AS DateTime2), N'Tạo bản nháp', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: Draft; phiên bản: 1', 1, N'f5cfed0ef176f78673bb5f7cded85569')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'8b82985b-facb-40ac-b762-bd309a53ec1f', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:34.4469438' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: Processing; phiên bản: 2', 1, N'47c12c6f3b037afc3961ad7a4c0f242f')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'b7bd6fe0-31af-4946-aaba-beef271b88b5', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T11:48:21.4088114' AS DateTime2), N'Cập nhật danh mục', N'Urgency', N'186c71d5-a43a-492a-8afa-81b75c5f88ec', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a9826af7-cf57-4501-8b0e-c36e3f8f4918', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-17T14:24:37.7732186' AS DateTime2), N'Phê duyệt', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: PendingApproval; phiên bản: 6', 1, N'4eaf2a6a32e634d17fdad4041986f57e')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'051da6bc-3cf8-45db-a57b-c3fb4fb812fd', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:47:25.1568748' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: Draft; phiên bản: 2', 1, N'2e7e68969668db7ded15bcc8e42f85f2')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'67062d8d-186a-49cc-9a7b-c5ad3225bdd9', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:06:34.5962335' AS DateTime2), N'Ghi nhận đã gửi', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Issued; phiên bản: 7', 1, N'd3ea7b771fe81b15787c3eff42faf55a')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'e33e5e3f-ea8a-405a-ad2f-c6ea9b9aaca9', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:47:57.9947999' AS DateTime2), N'Phê duyệt', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: PendingApproval; phiên bản: 7', 1, N'77621da1b48f159a6e58408a155fad00')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a026b71c-5477-4e23-8825-c76de393980c', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T10:06:53.2496784' AS DateTime2), N'Cập nhật danh mục', N'Urgency', N'new', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'9a399af7-12c0-4441-9e30-c8a6587d137f', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:51.9124016' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Draft; phiên bản: 4', 1, N'0c84a351d93a8a83519fd141ad07505d')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'b736c7f8-e442-4ac0-8277-c8de9198297a', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T11:48:31.0724106' AS DateTime2), N'Cập nhật tài khoản / quyền', N'User', N'0af9d78e-ed85-4c7f-9f14-a688d1e9518e', N'Vai trò ReadOnly; hoạt động False', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'6ec0fb65-1cec-4f96-936a-c960e2c84fd0', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:31.0554869' AS DateTime2), N'Xin gia hạn', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: Processing; phiên bản: 2', 1, N'9a83606f6cd6db7746deeda861a90fbc')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'1a341446-5fd8-4402-8956-cac4dcd23557', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:22:56.5526315' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: Draft; phiên bản: 2', 1, N'23bbe4765873d7391a813345f858b89b')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'ea7b2d4e-601f-43de-bf9d-d1bb4f379c4e', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:25:03.2815685' AS DateTime2), N'Lưu trữ', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Archived; phiên bản: 7', 1, N'd1199f484ea9380e994e8ad5e100566f')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'0d8807ec-6ee8-49b0-88dc-d27da9a06a09', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-17T14:23:58.5304256' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'2850aa43-06f0-4f35-8b73-d2cee06046d3', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:47:26.1045397' AS DateTime2), N'Đọc tệp', N'Attachment', N'b35060f0-f5f9-4a9f-b041-2ae9ab787b84', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'd958e15b-7cbc-4500-88f3-d5bc1f87d81a', N'0af9d78e-ed85-4c7f-9f14-a688d1e9518e', CAST(N'2026-11-16T11:48:28.8475764' AS DateTime2), N'Khôi phục mật khẩu', N'Account', N'0af9d78e-ed85-4c7f-9f14-a688d1e9518e', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'2c04cbb5-a8fc-450c-a729-d8cd4bde4100', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:57.5977355' AS DateTime2), N'Trình phê duyệt', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: PendingApproval; phiên bản: 7', 1, N'fcf865e1be0e15538f446bc4524741af')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'c34da787-428f-4d38-8d63-d8e9218f865f', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:23:11.6341260' AS DateTime2), N'Tiếp nhận công việc', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: Processing; phiên bản: 2', 1, N'b1b0cedc62f9ae75172cf48be05a91ec')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'c143a2d0-d804-43be-868e-dbb907866193', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T11:48:11.0227647' AS DateTime2), N'Cập nhật danh mục', N'AccessLevel', N'new', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'e0d2a6e4-d602-4a57-b8ac-dc2332bcd8d8', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:06:31.9010504' AS DateTime2), N'Ghi nhận đã gửi', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Issued; phiên bản: 7', 1, N'7f944c2f8349609d5d2f2e5f37e3be44')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'd5cc1356-8330-4b95-bb4b-dc2915764c2f', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:48:00.1605337' AS DateTime2), N'Ghi nhận tiếp nhận', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Issued; phiên bản: 7', 1, N'5e4408dbb99d5cc6dd01df377784b3e2')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a6db0f4c-0ce2-4721-bd69-dd6223511361', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T14:10:23.6404083' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'dff4e083-8d3f-4a5d-ae05-dd94296868b7', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:17.6252208' AS DateTime2), N'Trình phê duyệt', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: PendingApproval; phiên bản: 2', 1, N'579533d82b242a7d95a21ae96a3d5f61')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'096253fc-72da-490f-a55e-de5bddfeb8d1', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-16T11:47:58.4112897' AS DateTime2), N'Phê duyệt', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Approved; phiên bản: 7', 1, N'3e438b45f1f362c0d276c763bdb0134c')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'af6b079b-c713-43ac-a14f-df921d3bb347', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-16T10:05:39.5579564' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a502228a-5402-43d9-ba88-e0bf79acb885', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:05:31.0939157' AS DateTime2), N'Lưu trữ', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: Archived; phiên bản: 2', 1, N'281243a11360b0472130efff649759d4')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a522153f-f2ff-4853-aad7-e17d2cdad25f', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:23:14.2547983' AS DateTime2), N'Xin gia hạn', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: Processing; phiên bản: 2', 1, N'f26a7c97f430f361b5c55ca0651becb7')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'30f5e98a-2b54-41ed-a8b1-e1b0b295a823', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T11:47:31.8670320' AS DateTime2), N'Từ chối gia hạn', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: Processing; phiên bản: 2', 1, N'e949e253b361255eb4023d30681bd42e')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'56afb3aa-d774-49f0-a056-e214a4335298', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T10:07:06.9954608' AS DateTime2), N'Cập nhật danh mục', N'Urgency', N'3f769f70-bf05-4f1c-be04-9043ca637772', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a57b2f01-69e0-4544-bace-e304ee0689b3', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-17T14:25:09.5757258' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'684246d7-2473-4c96-9138-e4eb00cdc211', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:48:58.6146710' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'b331a6f4-d226-4108-b200-e4fefe18f938', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:36.2629283' AS DateTime2), N'Trình phê duyệt', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: PendingApproval; phiên bản: 6', 1, N'90279cd97da577fef247db1b72b68fe3')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'48ebf3d4-224f-4aa1-bde2-e568c74d0989', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:43.2488057' AS DateTime2), N'Trình phê duyệt', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: PendingApproval; phiên bản: 7', 1, N'd4c9fe25cc0ee47c57e3850c7f68f512')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'42ca3732-dc24-4ba8-9d13-e56e0bf4ca09', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:05:58.7997235' AS DateTime2), N'Từ chối', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Rejected; phiên bản: 2', 1, N'14746bca53ebbcb908ecbf566cc78a71')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'b9e6f330-6046-4e10-a97c-e71cbef36fe0', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T11:48:01.1285922' AS DateTime2), N'Ghi nhận tiếp nhận', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Issued; phiên bản: 7', 1, N'3907f152958b4eedb472009ed8995eee')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'28d5dc19-3fb6-4155-bc18-e8d8931a51ab', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:05:13.1678873' AS DateTime2), N'Duyệt gia hạn', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: Processing; phiên bản: 2', 1, N'093de42a7d082af86c473ab26bc25edc')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'2336a75c-c09c-49a0-84ca-e8ec170c8990', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:55.4498812' AS DateTime2), N'Trình phê duyệt', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: PendingApproval; phiên bản: 6', 1, N'c8e5572e8b76358e823cecb2b9957a90')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'b86f754e-6f8b-4063-abb8-e912d04a9985', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:24:53.7490939' AS DateTime2), N'Ghi nhận tiếp nhận', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Issued; phiên bản: 7', 1, N'80f3e89bde0b5d5b360c36fca80ec1e0')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'f0febcc5-74b3-4888-afd3-e98d48c720fd', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:23:28.8798366' AS DateTime2), N'Nộp kết quả', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: ResultSubmitted; phiên bản: 2', 1, N'1f6fa905b021afa83b6e8afe730ad479')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'5afa5aab-e3c4-436d-899b-ea4b92cb1f4b', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:35.0890352' AS DateTime2), N'Nộp kết quả', N'Document', N'4bfb1c48-e452-4509-8201-d3282c88036a', N'Trạng thái: ResultSubmitted; phiên bản: 2', 1, N'6cb04c2acbc49f5fc730fff754e2e230')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'1087428c-74f7-45fd-a56e-ebd5b8057388', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:41.7952565' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Draft; phiên bản: 7', 1, N'73faef09e2ad88ba28f2ceab2a37eb3b')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'42a45328-6115-4227-ad6a-ef85c2bc7bd1', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:19:47.1989731' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'27f45846-d238-4689-a8ad-f0727a1e9907', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:14.5850580' AS DateTime2), N'Thêm nơi nhận', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Draft; phiên bản: 2', 1, N'f0da1a412286f57365d0e2aa18c27f73')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'b6ac8811-d3c4-4c5f-a6a2-f0c9f5b24dd2', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:06:43.7060773' AS DateTime2), N'Lưu trữ', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: Archived; phiên bản: 7', 1, N'3b4ff82907349bfff65bfb80788d27cb')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'6d186e8d-3565-43dc-9a1d-f2250c9d8f38', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:05:08.3333629' AS DateTime2), N'Từ chối gia hạn', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: Processing; phiên bản: 2', 1, N'7a10d565414fdedaa892e842f11b8f1e')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'56259f4c-0b22-4e22-a478-f2342885c2cd', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-17T14:24:59.5503373' AS DateTime2), N'Mở lại hồ sơ', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Issued; phiên bản: 7', 1, N'9b234fea185f1dcd804aae31d87c11ca')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'10f00572-7498-4d53-982a-f316b1f83696', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:52.4468507' AS DateTime2), N'Trình phê duyệt', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: PendingApproval; phiên bản: 4', 1, N'8c46c15d247618a3f08fee16d4873820')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'3d9f16e4-5a8a-4634-bbd6-f466de56cf4a', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:26.3177402' AS DateTime2), N'Nộp kết quả', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: ResultSubmitted; phiên bản: 2', 1, N'3f6bbc206a0b1130f33e9034e2cb288a')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'55370287-2e80-45b1-ba91-f48f9e2bf2b0', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:10.2746881' AS DateTime2), N'Thêm nơi nhận', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Draft; phiên bản: 2', 1, N'904e12db8e68aafc9a933fdafc448597')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'062b92a6-2f29-461c-9e25-f6701c7f8b42', N'e3dc7b49-0d39-4ae6-882d-58a04932cccf', CAST(N'2026-11-17T14:23:52.4151483' AS DateTime2), N'Đăng nhập', N'Account', N'', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'd9228b34-e6b5-4585-bed5-fa45f0b33516', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-17T14:24:34.7655517' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Draft; phiên bản: 6', 1, N'4dc6c318dd2be71011f1014306fdc283')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'5cb71408-a365-4cdf-be2d-fa49ccda4452', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-16T10:04:53.8917064' AS DateTime2), N'Đọc tệp', N'Attachment', N'ff88a820-8f03-444e-9b5d-d9a16b3e533b', N'', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'fdea8e22-5601-42c4-8c0b-fc6eded91ef0', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-17T14:23:31.8101359' AS DateTime2), N'Yêu cầu bổ sung', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: Processing; phiên bản: 2', 1, N'16e0840222f4390c30081f45da59e695')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'2310f20b-e6b8-4af6-97c7-fce0b7dd7f74', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:06:06.0873166' AS DateTime2), N'Trình phê duyệt', N'Document', N'2e2b8495-2982-40c5-8a12-fe023102161e', N'Trạng thái: PendingApproval; phiên bản: 4', 1, N'aa73458b15f033eae373473ff1f871ee')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a30b2506-e53d-4c23-abd1-fd73154a5ca5', N'57b23f48-97a1-428a-90da-ad757d833849', CAST(N'2026-11-16T10:07:21.2560631' AS DateTime2), N'Cập nhật tài khoản / quyền', N'User', N'766d5e25-a963-4b85-99aa-a3a47a437e48', N'Vai trò ReadOnly; hoạt động False', 1, N'')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'0836d4bf-49c9-4b9b-bb4f-fda11f704e9d', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:49.0891219' AS DateTime2), N'Trình phê duyệt', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: PendingApproval; phiên bản: 2', 1, N'3a4b06deed147b70983f3bbb51e5f569')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'2a729919-4cf0-4ac8-9b96-fe0769524e7b', N'c0150f53-3364-4940-8244-f8d71f16385a', CAST(N'2026-11-16T10:04:58.8044566' AS DateTime2), N'Phân công xử lý', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: Assigned; phiên bản: 2', 1, N'1a5265470dd472fb1b5d5def15f96df5')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'82ca0fad-59e5-4396-974b-feac4b01f6b8', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:24:48.6858768' AS DateTime2), N'Cấp số và phát hành', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Issued; phiên bản: 7', 1, N'3e67853132108cb874898dfad85b15fd')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'fa35592e-6a51-46b7-a82a-feeb065f768f', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:22:59.9376542' AS DateTime2), N'Đăng ký vào sổ', N'Document', N'eb8da295-23d8-4575-a59a-93de099cbce2', N'Trạng thái: Registered; phiên bản: 2', 1, N'0a4bfa55acff68e24fabce3fc5e8c633')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'5bb4f504-c35a-4dfb-b749-ff14aa30f8bf', N'e266e1ab-d8ef-4afc-b551-c0dd6a8905d1', CAST(N'2026-11-17T14:24:56.6690111' AS DateTime2), N'Ghi nhận tiếp nhận', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Issued; phiên bản: 7', 1, N'14da3bfd3dbe4ea70bc7f1e6810210a2')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a1d6f20c-28d0-4660-b9f1-ff83184a79ce', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T11:47:51.4960364' AS DateTime2), N'Cập nhật phiên bản', N'Document', N'3c9c6261-1059-47ec-afcd-b89f49975e89', N'Trạng thái: Draft; phiên bản: 3', 1, N'53642a90ae9ec1fb60a67ce22962d30e')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'20ae4935-ab90-4c08-ac7b-ffb3f9c904ad', N'7627944e-8eca-4825-b3fb-96b7f035a8ac', CAST(N'2026-11-17T14:24:40.0928608' AS DateTime2), N'Phê duyệt', N'Document', N'38f68ab2-3f3d-4355-bb73-fbae3d781731', N'Trạng thái: Approved; phiên bản: 6', 1, N'9929ad23291e5b6f61b276cadf560f4f')
GO
INSERT [dbo].[AuditLogs] ([Id], [ActorId], [CreatedUtc], [Action], [EntityType], [EntityId], [Detail], [Success], [CorrelationId]) VALUES (N'a7eaa129-c612-49b9-9dc1-ffc2f7be4cb6', N'8f3900ab-446e-4be8-baae-cb784761ff5a', CAST(N'2026-11-16T10:05:17.9021351' AS DateTime2), N'Tải phiên bản tệp', N'Document', N'2df28db0-1561-4bcd-8b1f-dfe3c5328fad', N'Trạng thái: Processing; phiên bản: 2', 1, N'e9fbcb8da319e78fa3647abdd7402b92')
GO
INSERT [dbo].[Settings] ([Key], [Value]) VALUES (N'ReminderHours', N'48')
GO
INSERT [dbo].[Settings] ([Key], [Value]) VALUES (N'SchoolName', N'Trường Đại học Nguyễn Trãi')
GO
ALTER TABLE [dbo].[ApprovalSteps]  WITH CHECK ADD  CONSTRAINT [FK_ApprovalSteps_Documents_DocumentId] FOREIGN KEY([DocumentId])
REFERENCES [dbo].[Documents] ([Id])
GO
ALTER TABLE [dbo].[ApprovalSteps] CHECK CONSTRAINT [FK_ApprovalSteps_Documents_DocumentId]
GO
ALTER TABLE [dbo].[ArchiveFolders]  WITH CHECK ADD  CONSTRAINT [FK_ArchiveFolders_Departments_DepartmentId] FOREIGN KEY([DepartmentId])
REFERENCES [dbo].[Departments] ([Id])
GO
ALTER TABLE [dbo].[ArchiveFolders] CHECK CONSTRAINT [FK_ArchiveFolders_Departments_DepartmentId]
GO
ALTER TABLE [dbo].[ArchiveLinks]  WITH CHECK ADD  CONSTRAINT [FK_ArchiveLinks_ArchiveFolders_FolderId] FOREIGN KEY([FolderId])
REFERENCES [dbo].[ArchiveFolders] ([Id])
GO
ALTER TABLE [dbo].[ArchiveLinks] CHECK CONSTRAINT [FK_ArchiveLinks_ArchiveFolders_FolderId]
GO
ALTER TABLE [dbo].[ArchiveLinks]  WITH CHECK ADD  CONSTRAINT [FK_ArchiveLinks_Documents_DocumentId] FOREIGN KEY([DocumentId])
REFERENCES [dbo].[Documents] ([Id])
GO
ALTER TABLE [dbo].[ArchiveLinks] CHECK CONSTRAINT [FK_ArchiveLinks_Documents_DocumentId]
GO
ALTER TABLE [dbo].[AspNetRoleClaims]  WITH CHECK ADD  CONSTRAINT [FK_AspNetRoleClaims_AspNetRoles_RoleId] FOREIGN KEY([RoleId])
REFERENCES [dbo].[AspNetRoles] ([Id])
GO
ALTER TABLE [dbo].[AspNetRoleClaims] CHECK CONSTRAINT [FK_AspNetRoleClaims_AspNetRoles_RoleId]
GO
ALTER TABLE [dbo].[AspNetUserClaims]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserClaims_AspNetUsers_UserId] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
GO
ALTER TABLE [dbo].[AspNetUserClaims] CHECK CONSTRAINT [FK_AspNetUserClaims_AspNetUsers_UserId]
GO
ALTER TABLE [dbo].[AspNetUserLogins]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserLogins_AspNetUsers_UserId] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
GO
ALTER TABLE [dbo].[AspNetUserLogins] CHECK CONSTRAINT [FK_AspNetUserLogins_AspNetUsers_UserId]
GO
ALTER TABLE [dbo].[AspNetUserRoles]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserRoles_AspNetRoles_RoleId] FOREIGN KEY([RoleId])
REFERENCES [dbo].[AspNetRoles] ([Id])
GO
ALTER TABLE [dbo].[AspNetUserRoles] CHECK CONSTRAINT [FK_AspNetUserRoles_AspNetRoles_RoleId]
GO
ALTER TABLE [dbo].[AspNetUserRoles]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserRoles_AspNetUsers_UserId] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
GO
ALTER TABLE [dbo].[AspNetUserRoles] CHECK CONSTRAINT [FK_AspNetUserRoles_AspNetUsers_UserId]
GO
ALTER TABLE [dbo].[AspNetUsers]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUsers_Departments_DepartmentId] FOREIGN KEY([DepartmentId])
REFERENCES [dbo].[Departments] ([Id])
GO
ALTER TABLE [dbo].[AspNetUsers] CHECK CONSTRAINT [FK_AspNetUsers_Departments_DepartmentId]
GO
ALTER TABLE [dbo].[AspNetUserTokens]  WITH CHECK ADD  CONSTRAINT [FK_AspNetUserTokens_AspNetUsers_UserId] FOREIGN KEY([UserId])
REFERENCES [dbo].[AspNetUsers] ([Id])
GO
ALTER TABLE [dbo].[AspNetUserTokens] CHECK CONSTRAINT [FK_AspNetUserTokens_AspNetUsers_UserId]
GO
ALTER TABLE [dbo].[Attachments]  WITH CHECK ADD  CONSTRAINT [FK_Attachments_Documents_DocumentId] FOREIGN KEY([DocumentId])
REFERENCES [dbo].[Documents] ([Id])
GO
ALTER TABLE [dbo].[Attachments] CHECK CONSTRAINT [FK_Attachments_Documents_DocumentId]
GO
ALTER TABLE [dbo].[Counters]  WITH CHECK ADD  CONSTRAINT [FK_Counters_Registers_RegisterId] FOREIGN KEY([RegisterId])
REFERENCES [dbo].[Registers] ([Id])
GO
ALTER TABLE [dbo].[Counters] CHECK CONSTRAINT [FK_Counters_Registers_RegisterId]
GO
ALTER TABLE [dbo].[Departments]  WITH CHECK ADD  CONSTRAINT [FK_Departments_Departments_ParentId] FOREIGN KEY([ParentId])
REFERENCES [dbo].[Departments] ([Id])
GO
ALTER TABLE [dbo].[Departments] CHECK CONSTRAINT [FK_Departments_Departments_ParentId]
GO
ALTER TABLE [dbo].[DocumentComment]  WITH CHECK ADD  CONSTRAINT [FK_DocumentComment_Documents_DocumentId] FOREIGN KEY([DocumentId])
REFERENCES [dbo].[Documents] ([Id])
GO
ALTER TABLE [dbo].[DocumentComment] CHECK CONSTRAINT [FK_DocumentComment_Documents_DocumentId]
GO
ALTER TABLE [dbo].[DocumentHistory]  WITH CHECK ADD  CONSTRAINT [FK_DocumentHistory_Documents_DocumentId] FOREIGN KEY([DocumentId])
REFERENCES [dbo].[Documents] ([Id])
GO
ALTER TABLE [dbo].[DocumentHistory] CHECK CONSTRAINT [FK_DocumentHistory_Documents_DocumentId]
GO
ALTER TABLE [dbo].[DocumentRecipient]  WITH CHECK ADD  CONSTRAINT [FK_DocumentRecipient_Documents_DocumentId] FOREIGN KEY([DocumentId])
REFERENCES [dbo].[Documents] ([Id])
GO
ALTER TABLE [dbo].[DocumentRecipient] CHECK CONSTRAINT [FK_DocumentRecipient_Documents_DocumentId]
GO
ALTER TABLE [dbo].[Documents]  WITH CHECK ADD  CONSTRAINT [FK_Documents_CatalogEntries_AccessEntryId] FOREIGN KEY([AccessEntryId])
REFERENCES [dbo].[CatalogEntries] ([Id])
GO
ALTER TABLE [dbo].[Documents] CHECK CONSTRAINT [FK_Documents_CatalogEntries_AccessEntryId]
GO
ALTER TABLE [dbo].[Documents]  WITH CHECK ADD  CONSTRAINT [FK_Documents_CatalogEntries_TypeId] FOREIGN KEY([TypeId])
REFERENCES [dbo].[CatalogEntries] ([Id])
GO
ALTER TABLE [dbo].[Documents] CHECK CONSTRAINT [FK_Documents_CatalogEntries_TypeId]
GO
ALTER TABLE [dbo].[Documents]  WITH CHECK ADD  CONSTRAINT [FK_Documents_CatalogEntries_UrgencyEntryId] FOREIGN KEY([UrgencyEntryId])
REFERENCES [dbo].[CatalogEntries] ([Id])
GO
ALTER TABLE [dbo].[Documents] CHECK CONSTRAINT [FK_Documents_CatalogEntries_UrgencyEntryId]
GO
ALTER TABLE [dbo].[Documents]  WITH CHECK ADD  CONSTRAINT [FK_Documents_Departments_DepartmentId] FOREIGN KEY([DepartmentId])
REFERENCES [dbo].[Departments] ([Id])
GO
ALTER TABLE [dbo].[Documents] CHECK CONSTRAINT [FK_Documents_Departments_DepartmentId]
GO
ALTER TABLE [dbo].[Documents]  WITH CHECK ADD  CONSTRAINT [FK_Documents_Registers_RegisterId] FOREIGN KEY([RegisterId])
REFERENCES [dbo].[Registers] ([Id])
GO
ALTER TABLE [dbo].[Documents] CHECK CONSTRAINT [FK_Documents_Registers_RegisterId]
GO
ALTER TABLE [dbo].[DocumentVersion]  WITH CHECK ADD  CONSTRAINT [FK_DocumentVersion_Documents_DocumentId] FOREIGN KEY([DocumentId])
REFERENCES [dbo].[Documents] ([Id])
GO
ALTER TABLE [dbo].[DocumentVersion] CHECK CONSTRAINT [FK_DocumentVersion_Documents_DocumentId]
GO
ALTER TABLE [dbo].[IncomingDetails]  WITH CHECK ADD  CONSTRAINT [FK_IncomingDetails_Documents_DocumentId] FOREIGN KEY([DocumentId])
REFERENCES [dbo].[Documents] ([Id])
GO
ALTER TABLE [dbo].[IncomingDetails] CHECK CONSTRAINT [FK_IncomingDetails_Documents_DocumentId]
GO
ALTER TABLE [dbo].[Notifications]  WITH CHECK ADD  CONSTRAINT [FK_Notifications_Documents_DocumentId] FOREIGN KEY([DocumentId])
REFERENCES [dbo].[Documents] ([Id])
GO
ALTER TABLE [dbo].[Notifications] CHECK CONSTRAINT [FK_Notifications_Documents_DocumentId]
GO
ALTER TABLE [dbo].[OutgoingDetails]  WITH CHECK ADD  CONSTRAINT [FK_OutgoingDetails_Documents_DocumentId] FOREIGN KEY([DocumentId])
REFERENCES [dbo].[Documents] ([Id])
GO
ALTER TABLE [dbo].[OutgoingDetails] CHECK CONSTRAINT [FK_OutgoingDetails_Documents_DocumentId]
GO
ALTER TABLE [dbo].[Reminders]  WITH CHECK ADD  CONSTRAINT [FK_Reminders_WorkItems_WorkItemId] FOREIGN KEY([WorkItemId])
REFERENCES [dbo].[WorkItems] ([Id])
GO
ALTER TABLE [dbo].[Reminders] CHECK CONSTRAINT [FK_Reminders_WorkItems_WorkItemId]
GO
ALTER TABLE [dbo].[WorkItems]  WITH CHECK ADD  CONSTRAINT [FK_WorkItems_Documents_DocumentId] FOREIGN KEY([DocumentId])
REFERENCES [dbo].[Documents] ([Id])
GO
ALTER TABLE [dbo].[WorkItems] CHECK CONSTRAINT [FK_WorkItems_Documents_DocumentId]
GO
ALTER TABLE [dbo].[WorkItems]  WITH CHECK ADD  CONSTRAINT [FK_WorkItems_WorkItems_ParentId] FOREIGN KEY([ParentId])
REFERENCES [dbo].[WorkItems] ([Id])
GO
ALTER TABLE [dbo].[WorkItems] CHECK CONSTRAINT [FK_WorkItems_WorkItems_ParentId]
GO
