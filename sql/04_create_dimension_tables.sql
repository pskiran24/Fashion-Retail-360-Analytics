-- =========================================
-- 1. CUSTOMER DIMENSION
-- =========================================
USE [FashionRetailDB]
GO
/****** Object:  Table [dbo].[DimCustomer]    Script Date: 27-11-2026 19:37:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimCustomer](
	[CustomerKey] [int] IDENTITY(1,1) NOT NULL,
	[CustomerID] [varchar](20) NOT NULL,
	[CustomerName] [nvarchar](150) NOT NULL,
	[Gender] [varchar](20) NULL,
	[Age] [tinyint] NULL,
	[City] [nvarchar](100) NULL,
	[State] [nvarchar](100) NULL,
	[CustomerSegment] [varchar](30) NULL,
	[CreatedAt] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[CustomerKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[CustomerID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[DimCustomer] ADD  DEFAULT (sysdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[DimCustomer]  WITH CHECK ADD  CONSTRAINT [CK_Customer_Age] CHECK  (([Age]>=(18) AND [Age]<=(80)))
GO
ALTER TABLE [dbo].[DimCustomer] CHECK CONSTRAINT [CK_Customer_Age]
GO
-- =========================================
-- 2. DATE DIMENSION
-- =========================================
USE [FashionRetailDB]
GO
/****** Object:  Table [dbo].[DimDate]    Script Date: 27-11-2026 19:37:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimDate](
	[DateKey] [int] NOT NULL,
	[FullDate] [date] NOT NULL,
	[CalendarYear] [smallint] NULL,
	[QuarterNumber] [tinyint] NULL,
	[QuarterName] [varchar](2) NULL,
	[MonthNumber] [tinyint] NULL,
	[MonthName] [varchar](20) NULL,
	[MonthYear] [varchar](20) NULL,
	[DayNumber] [tinyint] NULL,
	[DayName] [varchar](20) NULL,
	[IsWeekend] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[DateKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[FullDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
-- =========================================
-- 3. PRODUCT DIMENSION
-- =========================================
USE [FashionRetailDB]
GO
/****** Object:  Table [dbo].[DimProduct]    Script Date: 27-11-2026 19:37:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimProduct](
	[ProductKey] [int] IDENTITY(1,1) NOT NULL,
	[ProductStageID] [int] NOT NULL,
	[Brand] [nvarchar](150) NULL,
	[Title] [nvarchar](500) NULL,
	[OriginalPrice] [decimal](12, 2) NULL,
	[SalePrice] [decimal](12, 2) NULL,
	[DiscountAmount] [decimal](12, 2) NULL,
	[DiscountPct] [decimal](8, 2) NULL,
	[HasMissingBrand] [bit] NULL,
	[HasMissingTitle] [bit] NULL,
	[HasMissingOriginalPrice] [bit] NULL,
	[HasMissingSalePrice] [bit] NULL,
	[DataQualityStatus] [nvarchar](100) NULL,
	[CreatedAt] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[ProductKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[DimProduct] ADD  DEFAULT (sysdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[DimProduct]  WITH CHECK ADD  CONSTRAINT [FK_DimProduct_Staging] FOREIGN KEY([ProductStageID])
REFERENCES [dbo].[Stg_Products] ([Product_Stage_ID])
GO
ALTER TABLE [dbo].[DimProduct] CHECK CONSTRAINT [FK_DimProduct_Staging]
GO
