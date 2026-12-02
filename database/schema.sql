IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [RevenueReports] (
        [RevenueReportId] int NOT NULL IDENTITY,
        [PeriodMonth] date NOT NULL,
        [Source] nvarchar(50) NOT NULL,
        [TransactionCount] int NOT NULL,
        [Amount] decimal(18,2) NOT NULL,
        [SharePercentage] decimal(5,2) NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__RevenueR__86917D6AB82AA3EC] PRIMARY KEY ([RevenueReportId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Roles] (
        [RoleId] int NOT NULL IDENTITY,
        [Name] nvarchar(50) NOT NULL,
        CONSTRAINT [PK__Roles__8AFACE1ADB9DFC50] PRIMARY KEY ([RoleId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [ToolCategories] (
        [CategoryId] int NOT NULL IDENTITY,
        [Name] nvarchar(100) NOT NULL,
        [Icon] nvarchar(50) NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__ToolCate__19093A0B1FE1825F] PRIMARY KEY ([CategoryId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Promotions] (
        [PromotionId] int NOT NULL IDENTITY,
        [Code] nvarchar(50) NOT NULL,
        [Description] nvarchar(300) NULL,
        [DiscountType] nvarchar(10) NOT NULL DEFAULT N'Percentage',
        [DiscountPercentage] decimal(5,2) NULL,
        [DiscountAmount] decimal(18,2) NULL,
        [CategoryId] int NULL,
        [StartDate] date NOT NULL,
        [EndDate] date NULL,
        [MaxUses] int NULL,
        [UsedCount] int NOT NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Scheduled',
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Promotio__52C42FCFBCC24D21] PRIMARY KEY ([PromotionId]),
        CONSTRAINT [FK_Promotions_Category] FOREIGN KEY ([CategoryId]) REFERENCES [ToolCategories] ([CategoryId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [AuditLogs] (
        [AuditLogId] bigint NOT NULL IDENTITY,
        [UserId] int NULL,
        [Action] nvarchar(30) NOT NULL,
        [EntityType] nvarchar(50) NOT NULL,
        [EntityId] nvarchar(50) NULL,
        [Details] nvarchar(max) NULL,
        [IpAddress] nvarchar(50) NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__AuditLog__EB5F6CBDD8B9AFFC] PRIMARY KEY ([AuditLogId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Bookings] (
        [BookingId] int NOT NULL IDENTITY,
        [ToolId] int NOT NULL,
        [BorrowerUserId] int NOT NULL,
        [LenderUserId] int NOT NULL,
        [PickupDate] date NOT NULL,
        [ReturnDate] date NOT NULL,
        [PickupTime] time NULL,
        [ReturnTime] time NULL,
        [PickupLocation] nvarchar(300) NULL,
        [ReturnLocation] nvarchar(300) NULL,
        [PickupNotes] nvarchar(max) NULL,
        [RentalAmount] decimal(18,2) NOT NULL,
        [InsuranceAmount] decimal(18,2) NOT NULL,
        [PlatformFee] decimal(18,2) NOT NULL,
        [DepositAmount] decimal(18,2) NOT NULL,
        [DepositStatus] nvarchar(20) NOT NULL DEFAULT N'Pending',
        [TotalAmount] decimal(18,2) NOT NULL,
        [WalletCreditApplied] decimal(18,2) NOT NULL,
        [FinalAmountDue] decimal(18,2) NOT NULL,
        [Status] nvarchar(30) NOT NULL DEFAULT N'Pending',
        [CancellationReason] nvarchar(max) NULL,
        [CancelledAt] datetime2 NULL,
        [PromotionId] int NULL,
        [PromotionDiscount] decimal(18,2) NOT NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        [UpdatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Bookings__73951AED97635D39] PRIMARY KEY ([BookingId]),
        CONSTRAINT [FK_Bookings_Promotion] FOREIGN KEY ([PromotionId]) REFERENCES [Promotions] ([PromotionId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Broadcasts] (
        [BroadcastId] int NOT NULL IDENTITY,
        [ZoneId] int NULL,
        [Title] nvarchar(200) NULL,
        [Message] nvarchar(max) NOT NULL,
        [Priority] nvarchar(20) NOT NULL DEFAULT N'Normal',
        [RecipientCount] int NOT NULL,
        [SentByUserId] int NOT NULL,
        [SentAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Broadcas__94A16DC015CE2887] PRIMARY KEY ([BroadcastId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Conversations] (
        [ConversationId] uniqueidentifier NOT NULL DEFAULT ((newid())),
        [BookingId] int NULL,
        [User1Id] int NOT NULL,
        [User2Id] int NOT NULL,
        [ToolId] int NULL,
        [Subject] nvarchar(200) NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        [LastMessageAt] datetime2 NULL,
        CONSTRAINT [PK__Conversa__C050D877DCDF21EE] PRIMARY KEY ([ConversationId]),
        CONSTRAINT [FK_Conversations_Booking] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([BookingId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [DamageReports] (
        [DamageReportId] int NOT NULL IDENTITY,
        [BookingId] int NOT NULL,
        [ToolId] int NOT NULL,
        [ReportedByUserId] int NOT NULL,
        [Description] nvarchar(max) NULL,
        [PhotoUrl] nvarchar(500) NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Submitted',
        [DisputeId] int NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__DamageRe__E448C0B5772813BD] PRIMARY KEY ([DamageReportId]),
        CONSTRAINT [FK_DamageReports_Booking] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([BookingId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Deposits] (
        [DepositId] int NOT NULL IDENTITY,
        [BookingId] int NOT NULL,
        [Amount] decimal(18,2) NOT NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Held',
        [HeldAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        [ReleasedAt] datetime2 NULL,
        [ReleasedToUserId] int NULL,
        [ForfeitReason] nvarchar(max) NULL,
        CONSTRAINT [PK__Deposits__AB60DF71393B7681] PRIMARY KEY ([DepositId]),
        CONSTRAINT [FK_Deposits_Booking] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([BookingId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Disposals] (
        [DisposalId] int NOT NULL IDENTITY,
        [ToolId] int NOT NULL,
        [Reason] nvarchar(30) NOT NULL,
        [ReasonDescription] nvarchar(max) NULL,
        [RecycleCenter] nvarchar(200) NULL,
        [Photos] nvarchar(max) NULL,
        [CancelFutureBookings] bit NOT NULL DEFAULT CAST(1 AS bit),
        [DisposedAt] date NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Pending',
        [ApprovedByUserId] int NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Disposal__206044232569FE92] PRIMARY KEY ([DisposalId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Disputes] (
        [DisputeId] int NOT NULL IDENTITY,
        [BookingId] int NOT NULL,
        [ToolId] int NOT NULL,
        [ReportedByUserId] int NOT NULL,
        [AgainstUserId] int NULL,
        [AgainstType] nvarchar(10) NOT NULL DEFAULT N'User',
        [Type] nvarchar(20) NOT NULL,
        [Description] nvarchar(max) NOT NULL,
        [PickupPhotoUrl] nvarchar(500) NULL,
        [ReturnPhotoUrl] nvarchar(500) NULL,
        [DamagePhotoUrl] nvarchar(500) NULL,
        [DepositAtRisk] decimal(18,2) NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Open',
        [Resolution] nvarchar(30) NULL,
        [ResolutionNotes] nvarchar(max) NULL,
        [RefundAmount] decimal(18,2) NULL,
        [AssignedLibrarianUserId] int NULL,
        [OpenedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        [ResolvedAt] datetime2 NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        [UpdatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Disputes__7A5F68AB7460C994] PRIMARY KEY ([DisputeId]),
        CONSTRAINT [FK_Disputes_Booking] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([BookingId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [ExternalRepairs] (
        [ExternalRepairId] int NOT NULL IDENTITY,
        [ToolId] int NOT NULL,
        [MaintenanceRecordId] int NULL,
        [RepairCenterName] nvarchar(200) NOT NULL,
        [ProblemDescription] nvarchar(max) NULL,
        [SentAt] date NULL,
        [ExpectedReturnAt] date NULL,
        [ActualReturnAt] date NULL,
        [Cost] decimal(18,2) NULL,
        [InvoiceUrl] nvarchar(500) NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Inspecting',
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__External__7D8FAB86F0CB7F4A] PRIMARY KEY ([ExternalRepairId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Handovers] (
        [HandoverId] int NOT NULL IDENTITY,
        [BookingId] int NOT NULL,
        [ToolId] int NOT NULL,
        [BorrowerUserId] int NOT NULL,
        [LenderUserId] int NOT NULL,
        [ScheduledAt] datetime2 NOT NULL,
        [Location] nvarchar(300) NULL,
        [QrCode] nvarchar(100) NOT NULL,
        [Type] nvarchar(10) NOT NULL DEFAULT N'Pickup',
        [Status] nvarchar(20) NOT NULL DEFAULT N'Scheduled',
        [PickupPhotoUrl] nvarchar(500) NULL,
        [ReturnPhotoUrl] nvarchar(500) NULL,
        [ChecklistMatchesListing] bit NULL,
        [ChecklistAccessories] bit NULL,
        [ChecklistNoDamage] bit NULL,
        [ChecklistBothPresent] bit NULL,
        [VerifiedAt] datetime2 NULL,
        [VerifiedByUserId] int NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Handover__DB2A1F815038847E] PRIMARY KEY ([HandoverId]),
        CONSTRAINT [FK_Handovers_Booking] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([BookingId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [InsuranceClaims] (
        [ClaimId] int NOT NULL IDENTITY,
        [BookingId] int NOT NULL,
        [ToolId] int NOT NULL,
        [ClaimantUserId] int NOT NULL,
        [ToolValue] decimal(18,2) NULL,
        [IncidentDate] date NULL,
        [Description] nvarchar(max) NULL,
        [DamagePhotoUrl] nvarchar(500) NULL,
        [PoliceReportUrl] nvarchar(500) NULL,
        [BookingRecordUrl] nvarchar(500) NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Open',
        [InsuranceReportGenerated] bit NOT NULL,
        [DecisionNotes] nvarchar(max) NULL,
        [PayoutAmount] decimal(18,2) NULL,
        [AssignedLibrarianUserId] int NULL,
        [SubmittedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        [UnderReviewAt] datetime2 NULL,
        [DecidedAt] datetime2 NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Insuranc__EF2E139B36E583EC] PRIMARY KEY ([ClaimId]),
        CONSTRAINT [FK_Claims_Booking] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([BookingId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [InventoryAudits] (
        [AuditId] int NOT NULL IDENTITY,
        [ToolId] int NOT NULL,
        [OwnerUserId] int NOT NULL,
        [ZoneId] int NOT NULL,
        [DueDate] date NOT NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Pending',
        [ToolPhotoUrl] nvarchar(500) NULL,
        [DatePaperPhotoUrl] nvarchar(500) NULL,
        [ReviewDecision] nvarchar(20) NULL,
        [ReviewNotes] nvarchar(max) NULL,
        [ReviewedByUserId] int NULL,
        [ReviewedAt] datetime2 NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Inventor__A17F23988971B1E5] PRIMARY KEY ([AuditId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [LateReturns] (
        [LateReturnId] int NOT NULL IDENTITY,
        [BookingId] int NOT NULL,
        [ToolId] int NOT NULL,
        [BorrowerUserId] int NOT NULL,
        [DueDate] date NOT NULL,
        [ActualReturnDate] date NULL,
        [DelayDays] int NOT NULL,
        [GraceHoursUsed] int NOT NULL,
        [PenaltyAmount] decimal(18,2) NOT NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Warning',
        [WarningSent] bit NOT NULL,
        [WarningSentAt] datetime2 NULL,
        [AccountFrozen] bit NOT NULL,
        [FrozenAt] datetime2 NULL,
        [ResolvedAt] datetime2 NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__LateRetu__77CE18EB71F239D1] PRIMARY KEY ([LateReturnId]),
        CONSTRAINT [FK_LateReturns_Booking] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([BookingId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [LibrarianTasks] (
        [TaskId] int NOT NULL IDENTITY,
        [LibrarianUserId] int NOT NULL,
        [ZoneId] int NULL,
        [Type] nvarchar(40) NOT NULL,
        [RelatedEntityType] nvarchar(30) NULL,
        [RelatedEntityId] nvarchar(50) NULL,
        [Title] nvarchar(200) NOT NULL,
        [Description] nvarchar(max) NULL,
        [DueAt] datetime2 NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Pending',
        [Priority] nvarchar(20) NOT NULL DEFAULT N'Normal',
        [CompletedAt] datetime2 NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Libraria__7C6949B1012CF692] PRIMARY KEY ([TaskId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [MaintenanceRecords] (
        [MaintenanceId] int NOT NULL IDENTITY,
        [ToolId] int NOT NULL,
        [TechnicianUserId] int NULL,
        [Type] nvarchar(20) NOT NULL,
        [Description] nvarchar(max) NULL,
        [Status] nvarchar(30) NOT NULL DEFAULT N'Scheduled',
        [Notes] nvarchar(max) NULL,
        [DurationHours] decimal(6,2) NULL,
        [ScheduledAt] datetime2 NULL,
        [CompletedAt] datetime2 NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Maintena__E60542D5D77CA1BD] PRIMARY KEY ([MaintenanceId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Messages] (
        [MessageId] bigint NOT NULL IDENTITY,
        [ConversationId] uniqueidentifier NOT NULL,
        [SenderUserId] int NOT NULL,
        [Body] nvarchar(max) NOT NULL,
        [IsRead] bit NOT NULL,
        [ReadAt] datetime2 NULL,
        [SentAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Messages__C87C0C9CA1AD4F1C] PRIMARY KEY ([MessageId]),
        CONSTRAINT [FK_Messages_Conversation] FOREIGN KEY ([ConversationId]) REFERENCES [Conversations] ([ConversationId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Notifications] (
        [NotificationId] bigint NOT NULL IDENTITY,
        [UserId] int NOT NULL,
        [Type] nvarchar(20) NOT NULL,
        [Title] nvarchar(200) NOT NULL,
        [Message] nvarchar(max) NULL,
        [Priority] nvarchar(20) NOT NULL DEFAULT N'Normal',
        [ActionUrl] nvarchar(500) NULL,
        [IsRead] bit NOT NULL,
        [ReadAt] datetime2 NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Notifica__20CF2E122F0B1C9F] PRIMARY KEY ([NotificationId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [PlatformSettings] (
        [SettingsId] int NOT NULL DEFAULT 1,
        [PlatformCommissionPercentage] decimal(5,2) NOT NULL DEFAULT 18.0,
        [InsurancePercentage] decimal(5,2) NOT NULL DEFAULT 5.0,
        [DefaultDepositPercentage] decimal(5,2) NOT NULL DEFAULT 20.0,
        [DefaultMaxBorrowDays] int NOT NULL DEFAULT 7,
        [DefaultCleaningBufferHours] int NOT NULL DEFAULT 10,
        [LateReturnGraceHours] int NOT NULL DEFAULT 2,
        [LateReturnPenaltyPerDay] decimal(18,2) NOT NULL DEFAULT 50.0,
        [BookingAutoApproveEnabled] bit NOT NULL,
        [EmailBookingConfirmationsEnabled] bit NOT NULL DEFAULT CAST(1 AS bit),
        [SmsLateReturnAlertsEnabled] bit NOT NULL DEFAULT CAST(1 AS bit),
        [PushNotificationsEnabled] bit NOT NULL DEFAULT CAST(1 AS bit),
        [WeeklyMaintenanceRemindersEnabled] bit NOT NULL DEFAULT CAST(1 AS bit),
        [PlatformPaused] bit NOT NULL,
        [UpdatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        [UpdatedByUserId] int NULL,
        CONSTRAINT [PK__Platform__991B19FCE7597595] PRIMARY KEY ([SettingsId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Ratings] (
        [RatingId] int NOT NULL IDENTITY,
        [BookingId] int NOT NULL,
        [ToolId] int NULL,
        [RaterUserId] int NOT NULL,
        [RatedUserId] int NULL,
        [Rating] int NOT NULL,
        [Comment] nvarchar(max) NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Ratings__FCCDF87C03C3016B] PRIMARY KEY ([RatingId]),
        CONSTRAINT [FK_Ratings_Booking] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([BookingId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Referrals] (
        [ReferralId] int NOT NULL IDENTITY,
        [ReferrerUserId] int NOT NULL,
        [ReferredUserId] int NOT NULL,
        [ReferralCode] nvarchar(50) NOT NULL,
        [CreditAmount] decimal(18,2) NOT NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Pending',
        [CompletedAt] datetime2 NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Referral__A2C4A96696B80405] PRIMARY KEY ([ReferralId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [TechnicianProfiles] (
        [UserId] int NOT NULL,
        [Specializations] nvarchar(max) NULL,
        [AssignedZoneIds] nvarchar(max) NULL,
        [ToolsRepairedCount] int NOT NULL,
        [AvgRepairTimeDays] decimal(5,2) NULL,
        [SuccessRate] decimal(5,2) NULL,
        [Rating] nvarchar(20) NULL,
        [OpenTasksCount] int NOT NULL,
        [Bio] nvarchar(max) NULL,
        CONSTRAINT [PK__Technici__1788CC4C85D5E2CE] PRIMARY KEY ([UserId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [ToolAvailability] (
        [AvailabilityId] bigint NOT NULL IDENTITY,
        [ToolId] int NOT NULL,
        [Date] date NOT NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Available',
        [BookingId] int NULL,
        CONSTRAINT [PK__ToolAvai__DA3979B1C64F8263] PRIMARY KEY ([AvailabilityId]),
        CONSTRAINT [FK_Availability_Booking] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([BookingId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [ToolPhotos] (
        [PhotoId] int NOT NULL IDENTITY,
        [ToolId] int NOT NULL,
        [Url] nvarchar(500) NOT NULL,
        [IsPrimary] bit NOT NULL,
        [SortOrder] int NOT NULL,
        CONSTRAINT [PK__ToolPhot__21B7B5E28A2802DC] PRIMARY KEY ([PhotoId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Tools] (
        [ToolId] int NOT NULL IDENTITY,
        [OwnerUserId] int NOT NULL,
        [CategoryId] int NOT NULL,
        [ZoneId] int NOT NULL,
        [Name] nvarchar(200) NOT NULL,
        [Brand] nvarchar(100) NULL,
        [Description] nvarchar(max) NULL,
        [Condition] nvarchar(20) NOT NULL DEFAULT N'Good',
        [Status] nvarchar(30) NOT NULL DEFAULT N'Available',
        [PricePerHour] decimal(18,2) NOT NULL,
        [PricePerDay] decimal(18,2) NOT NULL,
        [PricePerWeek] decimal(18,2) NULL,
        [DepositAmount] decimal(18,2) NOT NULL,
        [InsurancePercentage] decimal(5,2) NOT NULL DEFAULT 5.0,
        [MaxBorrowDays] int NOT NULL DEFAULT 7,
        [CleaningBufferHours] int NOT NULL DEFAULT 10,
        [BatteryHealthPercentage] int NULL,
        [UsageHours] int NOT NULL,
        [TotalRentals] int NOT NULL,
        [WeeklyMaintenanceThreshold] int NULL,
        [LastServiceAt] date NULL,
        [WarrantyExpiryDate] date NULL,
        [SafetyCertificateExpiry] date NULL,
        [SafetyCertificateUrl] nvarchar(500) NULL,
        [UserManualUrl] nvarchar(500) NULL,
        [SafetyVideoUrl] nvarchar(500) NULL,
        [RatingAverage] decimal(3,2) NOT NULL,
        [ReviewCount] int NOT NULL,
        [IsHighValue] bit NOT NULL,
        [IsActive] bit NOT NULL DEFAULT CAST(1 AS bit),
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        [UpdatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Tools__CC0CEB91FA573A2C] PRIMARY KEY ([ToolId]),
        CONSTRAINT [FK_Tools_Category] FOREIGN KEY ([CategoryId]) REFERENCES [ToolCategories] ([CategoryId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Transactions] (
        [TransactionId] int NOT NULL IDENTITY,
        [UserId] int NOT NULL,
        [BookingId] int NULL,
        [Type] nvarchar(20) NOT NULL,
        [Amount] decimal(18,2) NOT NULL,
        [BalanceAfter] decimal(18,2) NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Completed',
        [Description] nvarchar(500) NULL,
        [Reference] nvarchar(100) NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Transact__55433A6B0B461929] PRIMARY KEY ([TransactionId]),
        CONSTRAINT [FK_Transactions_Booking] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([BookingId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Users] (
        [UserId] int NOT NULL IDENTITY,
        [RoleId] int NOT NULL,
        [FullName] nvarchar(200) NOT NULL,
        [Email] nvarchar(256) NOT NULL,
        [Phone] nvarchar(50) NULL,
        [PasswordHash] nvarchar(500) NOT NULL,
        [Bio] nvarchar(max) NULL,
        [AvatarUrl] nvarchar(500) NULL,
        [KycStatus] nvarchar(20) NOT NULL DEFAULT N'Pending',
        [KycNationalId] nvarchar(100) NULL,
        [KycIdPhotoUrl] nvarchar(500) NULL,
        [KycSelfiePhotoUrl] nvarchar(500) NULL,
        [KycReviewedByUserId] int NULL,
        [KycReviewedAt] datetime2 NULL,
        [TrustScore] int NOT NULL DEFAULT 50,
        [RatingAverage] decimal(3,2) NOT NULL,
        [ReviewCount] int NOT NULL,
        [OnTimeReturnRate] decimal(5,2) NULL,
        [Tier] nvarchar(20) NOT NULL DEFAULT N'Member',
        [IsVerified] bit NOT NULL,
        [IsActive] bit NOT NULL DEFAULT CAST(1 AS bit),
        [ZoneId] int NULL,
        [ReferralCode] nvarchar(50) NULL,
        [EmailNotificationsEnabled] bit NOT NULL DEFAULT CAST(1 AS bit),
        [SmsNotificationsEnabled] bit NOT NULL,
        [PushNotificationsEnabled] bit NOT NULL DEFAULT CAST(1 AS bit),
        [WalletBalance] decimal(18,2) NOT NULL,
        [JoinedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        [LastActiveAt] datetime2 NULL,
        CONSTRAINT [PK__Users__1788CC4C391143B9] PRIMARY KEY ([UserId]),
        CONSTRAINT [FK_Users_KycReviewer] FOREIGN KEY ([KycReviewedByUserId]) REFERENCES [Users] ([UserId]),
        CONSTRAINT [FK_Users_Roles] FOREIGN KEY ([RoleId]) REFERENCES [Roles] ([RoleId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [UserSuspensions] (
        [SuspensionId] int NOT NULL IDENTITY,
        [UserId] int NOT NULL,
        [Type] nvarchar(20) NOT NULL,
        [Reason] nvarchar(30) NOT NULL,
        [ReasonDescription] nvarchar(max) NULL,
        [StartDate] date NOT NULL,
        [EndDate] date NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Active',
        [LiftedAt] datetime2 NULL,
        [LiftedByUserId] int NULL,
        [CreatedByUserId] int NOT NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__UserSusp__AB37704BA22B3225] PRIMARY KEY ([SuspensionId]),
        CONSTRAINT [FK_Suspensions_Creator] FOREIGN KEY ([CreatedByUserId]) REFERENCES [Users] ([UserId]),
        CONSTRAINT [FK_Suspensions_Lifter] FOREIGN KEY ([LiftedByUserId]) REFERENCES [Users] ([UserId]),
        CONSTRAINT [FK_Suspensions_User] FOREIGN KEY ([UserId]) REFERENCES [Users] ([UserId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE TABLE [Zones] (
        [ZoneId] int NOT NULL IDENTITY,
        [Name] nvarchar(100) NOT NULL,
        [LibrarianUserId] int NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK__Zones__601667B50501D747] PRIMARY KEY ([ZoneId]),
        CONSTRAINT [FK_Zones_Librarian] FOREIGN KEY ([LibrarianUserId]) REFERENCES [Users] ([UserId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AuditLogs_Created] ON [AuditLogs] ([CreatedAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AuditLogs_Entity] ON [AuditLogs] ([EntityType], [EntityId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AuditLogs_UserId] ON [AuditLogs] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Bookings_Borrower] ON [Bookings] ([BorrowerUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Bookings_Dates] ON [Bookings] ([PickupDate], [ReturnDate]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Bookings_Lender] ON [Bookings] ([LenderUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Bookings_PromotionId] ON [Bookings] ([PromotionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Bookings_Status] ON [Bookings] ([Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Bookings_Tool] ON [Bookings] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Broadcasts_SentByUserId] ON [Broadcasts] ([SentByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Broadcasts_ZoneId] ON [Broadcasts] ([ZoneId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Conversations_BookingId] ON [Conversations] ([BookingId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Conversations_ToolId] ON [Conversations] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Conversations_User1] ON [Conversations] ([User1Id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Conversations_User2] ON [Conversations] ([User2Id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UX_Conversations_PairBooking] ON [Conversations] ([User1Id], [User2Id], [BookingId]) WHERE ([BookingId] IS NOT NULL)');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UX_Conversations_PairNoBooking] ON [Conversations] ([User1Id], [User2Id]) WHERE ([BookingId] IS NULL)');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_DamageReports_BookingId] ON [DamageReports] ([BookingId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_DamageReports_DisputeId] ON [DamageReports] ([DisputeId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_DamageReports_ReportedByUserId] ON [DamageReports] ([ReportedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_DamageReports_ToolId] ON [DamageReports] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Deposits_ReleasedToUserId] ON [Deposits] ([ReleasedToUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [UX_Deposits_Booking] ON [Deposits] ([BookingId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Disposals_ApprovedByUserId] ON [Disposals] ([ApprovedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Disposals_ToolId] ON [Disposals] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Disputes_AgainstUserId] ON [Disputes] ([AgainstUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Disputes_AssignedLibrarianUserId] ON [Disputes] ([AssignedLibrarianUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Disputes_Booking] ON [Disputes] ([BookingId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Disputes_ReportedByUserId] ON [Disputes] ([ReportedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Disputes_Status] ON [Disputes] ([Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Disputes_ToolId] ON [Disputes] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_ExternalRepairs_MaintenanceRecordId] ON [ExternalRepairs] ([MaintenanceRecordId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_ExternalRepairs_ToolId] ON [ExternalRepairs] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Handovers_Booking] ON [Handovers] ([BookingId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Handovers_BorrowerUserId] ON [Handovers] ([BorrowerUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Handovers_LenderUserId] ON [Handovers] ([LenderUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Handovers_QrCode] ON [Handovers] ([QrCode]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Handovers_ToolId] ON [Handovers] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Handovers_VerifiedByUserId] ON [Handovers] ([VerifiedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [UQ__Handover__EE32FA443491A866] ON [Handovers] ([QrCode]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_InsuranceClaims_AssignedLibrarianUserId] ON [InsuranceClaims] ([AssignedLibrarianUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_InsuranceClaims_BookingId] ON [InsuranceClaims] ([BookingId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_InsuranceClaims_ClaimantUserId] ON [InsuranceClaims] ([ClaimantUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_InsuranceClaims_ToolId] ON [InsuranceClaims] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Audits_Status] ON [InventoryAudits] ([Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_InventoryAudits_OwnerUserId] ON [InventoryAudits] ([OwnerUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_InventoryAudits_ReviewedByUserId] ON [InventoryAudits] ([ReviewedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_InventoryAudits_ToolId] ON [InventoryAudits] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_InventoryAudits_ZoneId] ON [InventoryAudits] ([ZoneId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_LateReturns_BookingId] ON [LateReturns] ([BookingId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_LateReturns_BorrowerUserId] ON [LateReturns] ([BorrowerUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_LateReturns_Status] ON [LateReturns] ([Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_LateReturns_ToolId] ON [LateReturns] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_LibrarianTasks_ZoneId] ON [LibrarianTasks] ([ZoneId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Tasks_Librarian] ON [LibrarianTasks] ([LibrarianUserId], [Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Maintenance_Tool] ON [MaintenanceRecords] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_MaintenanceRecords_TechnicianUserId] ON [MaintenanceRecords] ([TechnicianUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Messages_Conversation] ON [Messages] ([ConversationId], [SentAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Messages_SenderUserId] ON [Messages] ([SenderUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Notifications_User] ON [Notifications] ([UserId], [IsRead], [CreatedAt]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_PlatformSettings_UpdatedByUserId] ON [PlatformSettings] ([UpdatedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Promotions_CategoryId] ON [Promotions] ([CategoryId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [UQ__Promotio__A25C5AA7766F56A5] ON [Promotions] ([Code]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Ratings_RatedUserId] ON [Ratings] ([RatedUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Ratings_RaterUserId] ON [Ratings] ([RaterUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Ratings_ToolId] ON [Ratings] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UX_Ratings_BookingRaterNoTarget] ON [Ratings] ([BookingId], [RaterUserId]) WHERE ([RatedUserId] IS NULL)');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UX_Ratings_BookingRaterTarget] ON [Ratings] ([BookingId], [RaterUserId], [RatedUserId]) WHERE ([RatedUserId] IS NOT NULL)');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Referrals_ReferredUserId] ON [Referrals] ([ReferredUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Referrals_ReferrerUserId] ON [Referrals] ([ReferrerUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [UQ_RevenueReports_Period_Source] ON [RevenueReports] ([PeriodMonth], [Source]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [UQ__Roles__737584F623DBBC03] ON [Roles] ([Name]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Availability_Date] ON [ToolAvailability] ([Date], [Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_ToolAvailability_BookingId] ON [ToolAvailability] ([BookingId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [UQ_ToolAvailability] ON [ToolAvailability] ([ToolId], [Date]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [UQ__ToolCate__737584F65D5829D8] ON [ToolCategories] ([Name]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_ToolPhotos_ToolId] ON [ToolPhotos] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Tools_Category] ON [Tools] ([CategoryId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Tools_Owner] ON [Tools] ([OwnerUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Tools_Status] ON [Tools] ([Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Tools_Zone] ON [Tools] ([ZoneId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Transactions_Booking] ON [Transactions] ([BookingId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Transactions_User] ON [Transactions] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Users_Email] ON [Users] ([Email]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Users_KycReviewedByUserId] ON [Users] ([KycReviewedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Users_RoleId] ON [Users] ([RoleId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Users_ZoneId] ON [Users] ([ZoneId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UQ__Users__7E0678120DAA43CF] ON [Users] ([ReferralCode]) WHERE [ReferralCode] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [UQ__Users__A9D1053481C0BA0E] ON [Users] ([Email]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Suspensions_User] ON [UserSuspensions] ([UserId], [Status]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_UserSuspensions_CreatedByUserId] ON [UserSuspensions] ([CreatedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_UserSuspensions_LiftedByUserId] ON [UserSuspensions] ([LiftedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Zones_LibrarianUserId] ON [Zones] ([LibrarianUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [UQ__Zones__737584F6598D9777] ON [Zones] ([Name]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [AuditLogs] ADD CONSTRAINT [FK_AuditLogs_User] FOREIGN KEY ([UserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Bookings] ADD CONSTRAINT [FK_Bookings_Borrower] FOREIGN KEY ([BorrowerUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Bookings] ADD CONSTRAINT [FK_Bookings_Lender] FOREIGN KEY ([LenderUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Bookings] ADD CONSTRAINT [FK_Bookings_Tool] FOREIGN KEY ([ToolId]) REFERENCES [Tools] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Broadcasts] ADD CONSTRAINT [FK_Broadcasts_Sender] FOREIGN KEY ([SentByUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Broadcasts] ADD CONSTRAINT [FK_Broadcasts_Zone] FOREIGN KEY ([ZoneId]) REFERENCES [Zones] ([ZoneId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Conversations] ADD CONSTRAINT [FK_Conversations_Tool] FOREIGN KEY ([ToolId]) REFERENCES [Tools] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Conversations] ADD CONSTRAINT [FK_Conversations_User1] FOREIGN KEY ([User1Id]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Conversations] ADD CONSTRAINT [FK_Conversations_User2] FOREIGN KEY ([User2Id]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [DamageReports] ADD CONSTRAINT [FK_DamageReports_Dispute] FOREIGN KEY ([DisputeId]) REFERENCES [Disputes] ([DisputeId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [DamageReports] ADD CONSTRAINT [FK_DamageReports_Tool] FOREIGN KEY ([ToolId]) REFERENCES [Tools] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [DamageReports] ADD CONSTRAINT [FK_DamageReports_User] FOREIGN KEY ([ReportedByUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Deposits] ADD CONSTRAINT [FK_Deposits_ReleasedTo] FOREIGN KEY ([ReleasedToUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Disposals] ADD CONSTRAINT [FK_Disposals_Approver] FOREIGN KEY ([ApprovedByUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Disposals] ADD CONSTRAINT [FK_Disposals_Tool] FOREIGN KEY ([ToolId]) REFERENCES [Tools] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Disputes] ADD CONSTRAINT [FK_Disputes_Against] FOREIGN KEY ([AgainstUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Disputes] ADD CONSTRAINT [FK_Disputes_Librarian] FOREIGN KEY ([AssignedLibrarianUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Disputes] ADD CONSTRAINT [FK_Disputes_Reporter] FOREIGN KEY ([ReportedByUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Disputes] ADD CONSTRAINT [FK_Disputes_Tool] FOREIGN KEY ([ToolId]) REFERENCES [Tools] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [ExternalRepairs] ADD CONSTRAINT [FK_ExtRepairs_Maint] FOREIGN KEY ([MaintenanceRecordId]) REFERENCES [MaintenanceRecords] ([MaintenanceId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [ExternalRepairs] ADD CONSTRAINT [FK_ExtRepairs_Tool] FOREIGN KEY ([ToolId]) REFERENCES [Tools] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Handovers] ADD CONSTRAINT [FK_Handovers_Borrower] FOREIGN KEY ([BorrowerUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Handovers] ADD CONSTRAINT [FK_Handovers_Lender] FOREIGN KEY ([LenderUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Handovers] ADD CONSTRAINT [FK_Handovers_Verifier] FOREIGN KEY ([VerifiedByUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Handovers] ADD CONSTRAINT [FK_Handovers_Tool] FOREIGN KEY ([ToolId]) REFERENCES [Tools] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [InsuranceClaims] ADD CONSTRAINT [FK_Claims_Claimant] FOREIGN KEY ([ClaimantUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [InsuranceClaims] ADD CONSTRAINT [FK_Claims_Librarian] FOREIGN KEY ([AssignedLibrarianUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [InsuranceClaims] ADD CONSTRAINT [FK_Claims_Tool] FOREIGN KEY ([ToolId]) REFERENCES [Tools] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [InventoryAudits] ADD CONSTRAINT [FK_Audits_Owner] FOREIGN KEY ([OwnerUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [InventoryAudits] ADD CONSTRAINT [FK_Audits_Reviewer] FOREIGN KEY ([ReviewedByUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [InventoryAudits] ADD CONSTRAINT [FK_Audits_Tool] FOREIGN KEY ([ToolId]) REFERENCES [Tools] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [InventoryAudits] ADD CONSTRAINT [FK_Audits_Zone] FOREIGN KEY ([ZoneId]) REFERENCES [Zones] ([ZoneId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [LateReturns] ADD CONSTRAINT [FK_LateReturns_Borrower] FOREIGN KEY ([BorrowerUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [LateReturns] ADD CONSTRAINT [FK_LateReturns_Tool] FOREIGN KEY ([ToolId]) REFERENCES [Tools] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [LibrarianTasks] ADD CONSTRAINT [FK_Tasks_Librarian] FOREIGN KEY ([LibrarianUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [LibrarianTasks] ADD CONSTRAINT [FK_Tasks_Zone] FOREIGN KEY ([ZoneId]) REFERENCES [Zones] ([ZoneId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [MaintenanceRecords] ADD CONSTRAINT [FK_Maintenance_Tech] FOREIGN KEY ([TechnicianUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [MaintenanceRecords] ADD CONSTRAINT [FK_Maintenance_Tool] FOREIGN KEY ([ToolId]) REFERENCES [Tools] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Messages] ADD CONSTRAINT [FK_Messages_Sender] FOREIGN KEY ([SenderUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Notifications] ADD CONSTRAINT [FK_Notifications_User] FOREIGN KEY ([UserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD CONSTRAINT [FK_Settings_Updater] FOREIGN KEY ([UpdatedByUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Ratings] ADD CONSTRAINT [FK_Ratings_Rated] FOREIGN KEY ([RatedUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Ratings] ADD CONSTRAINT [FK_Ratings_Rater] FOREIGN KEY ([RaterUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Ratings] ADD CONSTRAINT [FK_Ratings_Tool] FOREIGN KEY ([ToolId]) REFERENCES [Tools] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Referrals] ADD CONSTRAINT [FK_Referrals_Referred] FOREIGN KEY ([ReferredUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Referrals] ADD CONSTRAINT [FK_Referrals_Referrer] FOREIGN KEY ([ReferrerUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [TechnicianProfiles] ADD CONSTRAINT [FK_TechProfiles_User] FOREIGN KEY ([UserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [ToolAvailability] ADD CONSTRAINT [FK_Availability_Tool] FOREIGN KEY ([ToolId]) REFERENCES [Tools] ([ToolId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [ToolPhotos] ADD CONSTRAINT [FK_ToolPhotos_Tool] FOREIGN KEY ([ToolId]) REFERENCES [Tools] ([ToolId]) ON DELETE CASCADE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Tools] ADD CONSTRAINT [FK_Tools_Owner] FOREIGN KEY ([OwnerUserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Tools] ADD CONSTRAINT [FK_Tools_Zone] FOREIGN KEY ([ZoneId]) REFERENCES [Zones] ([ZoneId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Transactions] ADD CONSTRAINT [FK_Transactions_User] FOREIGN KEY ([UserId]) REFERENCES [Users] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    ALTER TABLE [Users] ADD CONSTRAINT [FK_Users_Zones] FOREIGN KEY ([ZoneId]) REFERENCES [Zones] ([ZoneId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261114231500_InitialCreate'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261114231500_InitialCreate', N'10.0.0');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261122020217_DataEnhancements'
)
BEGIN
    ALTER TABLE [Users] ADD [EmailVerificationToken] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261122020217_DataEnhancements'
)
BEGIN
    ALTER TABLE [Users] ADD [EmailVerifiedAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261122020217_DataEnhancements'
)
BEGIN
    ALTER TABLE [Users] ADD [PasswordResetExpiresAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261122020217_DataEnhancements'
)
BEGIN
    ALTER TABLE [Users] ADD [PasswordResetToken] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261122020217_DataEnhancements'
)
BEGIN
    ALTER TABLE [ToolPhotos] ADD [DocumentType] nvarchar(20) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261122020217_DataEnhancements'
)
BEGIN
    ALTER TABLE [ToolPhotos] ADD [WarrantyExpiry] date NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261122020217_DataEnhancements'
)
BEGIN
    ALTER TABLE [ToolCategories] ADD [ParentCategoryId] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261122020217_DataEnhancements'
)
BEGIN
    CREATE INDEX [IX_ToolCategories_ParentCategoryId] ON [ToolCategories] ([ParentCategoryId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261122020217_DataEnhancements'
)
BEGIN
    ALTER TABLE [ToolCategories] ADD CONSTRAINT [FK_ToolCategories_Parent] FOREIGN KEY ([ParentCategoryId]) REFERENCES [ToolCategories] ([CategoryId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261122020217_DataEnhancements'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261122020217_DataEnhancements', N'10.0.0');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    DROP TABLE [Disposals];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    DROP TABLE [ExternalRepairs];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    DROP TABLE [InventoryAudits];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    DROP TABLE [TechnicianProfiles];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    DROP TABLE [MaintenanceRecords];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Users] ADD [DebtBalance] decimal(18,2) NOT NULL DEFAULT 0.0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Users] ADD [IsFrozen] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Tools] ADD [EstimatedValue] decimal(18,2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Tools] ADD [LocationLat] float NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Tools] ADD [LocationLong] float NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Ratings] ADD [IsHidden] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [CancellationFeePercent] decimal(18,2) NOT NULL DEFAULT 0.0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [CancellationGraceHours] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [DebtDeadlineDays] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [LateFineDay1Amount] decimal(18,2) NOT NULL DEFAULT 0.0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [LateFineDay2Amount] decimal(18,2) NOT NULL DEFAULT 0.0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [LateFineWeekAmount] decimal(18,2) NOT NULL DEFAULT 0.0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [PlatformSettings] ADD [PaymentDeadlineHours] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Handovers] ADD [OverrideByUserId] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Handovers] ADD [OverrideEvidenceUrl] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Handovers] ADD [OverrideReason] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Handovers] ADD [ScannedByRole] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Disputes] ADD [ResolutionAmount] decimal(18,2) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Disputes] ADD [ResolvedByLibrarianId] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    DECLARE @var nvarchar(max);
    SELECT @var = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[DamageReports]') AND [c].[name] = N'Status');
    IF @var IS NOT NULL EXEC(N'ALTER TABLE [DamageReports] DROP CONSTRAINT ' + @var + ';');
    ALTER TABLE [DamageReports] ADD DEFAULT N'Open' FOR [Status];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [DamageReports] ADD [ResolvedAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Bookings] ADD [CancellationFeeAmount] decimal(18,2) NOT NULL DEFAULT 0.0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Bookings] ADD [CompletedAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Bookings] ADD [OwnerApprovedAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Bookings] ADD [PaidAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Bookings] ADD [PaymentDeadlineAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Bookings] ADD [RefundAmount] decimal(18,2) NOT NULL DEFAULT 0.0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    ALTER TABLE [Bookings] ADD [ReturnedAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    CREATE TABLE [DamageReportComments] (
        [DamageReportCommentId] int NOT NULL IDENTITY,
        [DamageReportId] int NOT NULL,
        [UserId] int NOT NULL,
        [Body] nvarchar(2000) NOT NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK_DamageReportComments] PRIMARY KEY ([DamageReportCommentId]),
        CONSTRAINT [FK_DamageReportComments_DamageReports_DamageReportId] FOREIGN KEY ([DamageReportId]) REFERENCES [DamageReports] ([DamageReportId]) ON DELETE CASCADE,
        CONSTRAINT [FK_DamageReportComments_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([UserId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    CREATE TABLE [Debts] (
        [DebtId] int NOT NULL IDENTITY,
        [UserId] int NOT NULL,
        [Amount] decimal(18,2) NOT NULL,
        [Reason] nvarchar(20) NOT NULL,
        [BookingId] int NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Active',
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        [DeadlineAt] datetime2 NOT NULL,
        [PaidAt] datetime2 NULL,
        CONSTRAINT [PK_Debts] PRIMARY KEY ([DebtId]),
        CONSTRAINT [FK_Debts_Bookings_BookingId] FOREIGN KEY ([BookingId]) REFERENCES [Bookings] ([BookingId]) ON DELETE SET NULL,
        CONSTRAINT [FK_Debts_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([UserId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    CREATE TABLE [KycDocuments] (
        [KycDocumentId] int NOT NULL IDENTITY,
        [UserId] int NOT NULL,
        [IdCardFrontPath] nvarchar(300) NOT NULL,
        [IdCardBackPath] nvarchar(300) NOT NULL,
        [SelfiePath] nvarchar(300) NOT NULL,
        [Status] nvarchar(20) NOT NULL,
        [RejectionReason] nvarchar(500) NULL,
        [ReviewedByLibrarianId] int NULL,
        [ReviewedAt] datetime2 NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK_KycDocuments] PRIMARY KEY ([KycDocumentId]),
        CONSTRAINT [FK_KycDocuments_Users_ReviewedByLibrarianId] FOREIGN KEY ([ReviewedByLibrarianId]) REFERENCES [Users] ([UserId]) ON DELETE SET NULL,
        CONSTRAINT [FK_KycDocuments_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([UserId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    CREATE TABLE [ReviewComplaints] (
        [ReviewComplaintId] int NOT NULL IDENTITY,
        [RatingId] int NOT NULL,
        [ReporterUserId] int NOT NULL,
        [Reason] nvarchar(100) NOT NULL,
        [Description] nvarchar(1000) NULL,
        [Status] nvarchar(20) NOT NULL DEFAULT N'Pending',
        [LibrarianDecision] nvarchar(500) NULL,
        [DecidedByLibrarianId] int NULL,
        [DecidedAt] datetime2 NULL,
        [CreatedAt] datetime2 NOT NULL DEFAULT ((sysutcdatetime())),
        CONSTRAINT [PK_ReviewComplaints] PRIMARY KEY ([ReviewComplaintId]),
        CONSTRAINT [FK_ReviewComplaints_Ratings_RatingId] FOREIGN KEY ([RatingId]) REFERENCES [Ratings] ([RatingId]) ON DELETE CASCADE,
        CONSTRAINT [FK_ReviewComplaints_Users_DecidedByLibrarianId] FOREIGN KEY ([DecidedByLibrarianId]) REFERENCES [Users] ([UserId]) ON DELETE SET NULL,
        CONSTRAINT [FK_ReviewComplaints_Users_ReporterUserId] FOREIGN KEY ([ReporterUserId]) REFERENCES [Users] ([UserId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    CREATE INDEX [IX_DamageReportComments_DamageReportId] ON [DamageReportComments] ([DamageReportId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    CREATE INDEX [IX_DamageReportComments_UserId] ON [DamageReportComments] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    CREATE INDEX [IX_Debts_BookingId] ON [Debts] ([BookingId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    CREATE INDEX [IX_Debts_UserId] ON [Debts] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    CREATE INDEX [IX_KycDocuments_ReviewedByLibrarianId] ON [KycDocuments] ([ReviewedByLibrarianId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    CREATE INDEX [IX_KycDocuments_UserId] ON [KycDocuments] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    CREATE INDEX [IX_ReviewComplaints_DecidedByLibrarianId] ON [ReviewComplaints] ([DecidedByLibrarianId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    CREATE INDEX [IX_ReviewComplaints_RatingId] ON [ReviewComplaints] ([RatingId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    CREATE INDEX [IX_ReviewComplaints_ReporterUserId] ON [ReviewComplaints] ([ReporterUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261202023714_SpecRework'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261202023714_SpecRework', N'10.0.0');
END;

COMMIT;
GO


/* ---------------------------------------------------------------------
   SEED DATA — roles, categories, zones, settings, demo users & tools
   ------------------------------------------------------------------- */

INSERT INTO dbo.Roles (Name) VALUES ('Member'), ('Librarian'), ('Admin');
GO

INSERT INTO dbo.ToolCategories (Name, Icon) VALUES
    ('Power Tools',    'fas fa-bolt'),
    ('Hand Tools',     'fas fa-screwdriver-wrench'),
    ('Garden',         'fas fa-seedling'),
    ('3D Printing',    'fas fa-cube'),
    ('Woodworking',    'fas fa-hammer');
GO

INSERT INTO dbo.Zones (Name) VALUES
    ('Nasr City'), ('Maadi'), ('Heliopolis'), ('Dokki'), ('Zamalek'),
    ('New Cairo'), ('6th of October'), ('Shubra');
GO

INSERT INTO dbo.PlatformSettings
    (SettingsId, PlatformCommissionPercentage, InsurancePercentage, DefaultDepositPercentage,
     DefaultMaxBorrowDays, PaymentDeadlineHours, DebtDeadlineDays,
     CancellationFeePercent, CancellationGraceHours,
     LateFineDay1Amount, LateFineDay2Amount, LateFineWeekAmount)
VALUES (1, 18.00, 5.00, 30.00, 7, 12, 14, 20.00, 2, 50.00, 100.00, 300.00);
GO

-- Demo users (replace PasswordHash with real password hashes)
INSERT INTO dbo.Users (RoleId, FullName, Email, Phone, PasswordHash, KycStatus, Tier, ZoneId, TrustScore, RatingAverage, ReferralCode)
SELECT r.RoleId, u.FullName, u.Email, u.Phone, u.Hash, 'Approved', u.Tier, z.ZoneId, u.Trust, u.Rating, u.Ref
FROM (VALUES
    ('Admin',       'System Admin',    'admin@toolshare.local',    '01000000001', 'HASH_ADMIN',       'Staff',  'Nasr City',       50, 5.00, 'ADMIN10'),
    ('Librarian',   'Mona Adel',       'librarian@toolshare.local','01000000002', 'HASH_LIBRARIAN',   'Staff',  'Nasr City',       20, 4.80, 'LIB10'),
    ('Member',      'Ahmed Hassan',    'member@toolshare.local',   '01000000004', 'HASH_MEMBER',      'Member', 'Maadi',           10, 4.60, 'AHMED10'),
    ('Member',      'Sara Mostafa',    'sara@toolshare.local',     '01000000005', 'HASH_SARA',        'Pro',    'Zamalek',         20, 4.70, 'SARA10'),
    ('Member',      'Monika Adel',     'monika@toolshare.local',   '01000000006', 'HASH_MONIKA',      'Pro',    'Nasr City',       20, 4.90, 'MONIKA10')
) AS u(RoleName, FullName, Email, Phone, Hash, Tier, ZoneName, Trust, Rating, Ref)
JOIN dbo.Roles r ON r.Name = u.RoleName
JOIN dbo.Zones z ON z.Name = u.ZoneName;
GO

-- Demo tools (daily pricing + estimated value for deposit calculation)
INSERT INTO dbo.Tools
    (OwnerUserId, CategoryId, ZoneId, Name, Brand, Description, Condition, Status,
     PricePerDay, EstimatedValue, InsurancePercentage,
     MaxBorrowDays, RatingAverage, ReviewCount, TotalRentals, IsHighValue)
SELECT
    (SELECT UserId FROM dbo.Users WHERE Email = 'monika@toolshare.local'),
    c.CategoryId, z.ZoneId, t.Name, t.Brand, t.Descr, t.Cond, 'Available',
    t.Pd, t.Ev, 5.00, 7, t.Rating, t.Reviews, t.Rentals, t.HighVal
FROM (VALUES
    ('Power Tools',  'Nasr City', 'Cordless Drill',   'Bosch',    '18V brushless drill',            'Excellent', 75.00,  2000.00, 4.9, 34, 58, 0),
    ('Power Tools',  'Nasr City', 'Angle Grinder',    'Makita',   '4.5 inch angle grinder',         'Good',      90.00,  1500.00, 4.7, 21, 33, 0),
    ('3D Printing',  'Zamalek',   '3D Printer',       'Prusa',    'MK3S+ resin printer',            'Excellent', 300.00, 8000.00, 4.8, 12, 19, 1),
    ('Garden',       'Maadi',     'Garden Shears',    'Fiskars',  'Bypass pruning shears',          'Good',      30.00,   200.00, 4.5, 18, 44, 0),
    ('Hand Tools',   'Heliopolis', 'Tool Kit',        'Stanley',  '65-piece home tool set',        'Good',      50.00,   800.00, 4.6, 27, 71, 0)
) AS t(CategoryName, ZoneName, Name, Brand, Descr, Cond, Pd, Ev, Rating, Reviews, Rentals, HighVal)
JOIN dbo.ToolCategories c ON c.Name = t.CategoryName
JOIN dbo.Zones z ON z.Name = t.ZoneName;
GO
