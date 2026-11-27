USE [FashionRetailDB]
GO
/****** Object:  Table [dbo].[FactOrderItems]    Script Date: 27-11-2026 19:37:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FactOrderItems](
	[OrderItemKey] [int] IDENTITY(1,1) NOT NULL,
	[OrderKey] [int] NOT NULL,
	[ProductKey] [int] NOT NULL,
	[Quantity] [smallint] NOT NULL,
	[UnitSalePrice] [decimal](12, 2) NOT NULL,
	[LineRevenue]  AS (CONVERT([decimal](14,2),[Quantity]*[UnitSalePrice])) PERSISTED,
PRIMARY KEY CLUSTERED 
(
	[OrderItemKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[FactOrderItems]  WITH CHECK ADD  CONSTRAINT [FK_FactOrderItems_Order] FOREIGN KEY([OrderKey])
REFERENCES [dbo].[FactOrders] ([OrderKey])
GO
ALTER TABLE [dbo].[FactOrderItems] CHECK CONSTRAINT [FK_FactOrderItems_Order]
GO
ALTER TABLE [dbo].[FactOrderItems]  WITH CHECK ADD  CONSTRAINT [FK_FactOrderItems_Product] FOREIGN KEY([ProductKey])
REFERENCES [dbo].[DimProduct] ([ProductKey])
GO
ALTER TABLE [dbo].[FactOrderItems] CHECK CONSTRAINT [FK_FactOrderItems_Product]
GO
ALTER TABLE [dbo].[FactOrderItems]  WITH CHECK ADD  CONSTRAINT [CK_FactOrderItems_Price] CHECK  (([UnitSalePrice]>=(0)))
GO
ALTER TABLE [dbo].[FactOrderItems] CHECK CONSTRAINT [CK_FactOrderItems_Price]
GO
ALTER TABLE [dbo].[FactOrderItems]  WITH CHECK ADD  CONSTRAINT [CK_FactOrderItems_Quantity] CHECK  (([Quantity]>(0)))
GO
ALTER TABLE [dbo].[FactOrderItems] CHECK CONSTRAINT [CK_FactOrderItems_Quantity]
GO

USE [FashionRetailDB]
GO
/****** Object:  Table [dbo].[FactOrders]    Script Date: 27-11-2026 19:37:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FactOrders](
	[OrderKey] [int] IDENTITY(1,1) NOT NULL,
	[OrderID] [varchar](30) NOT NULL,
	[CustomerKey] [int] NOT NULL,
	[OrderDateKey] [int] NOT NULL,
	[OrderStatus] [varchar](30) NOT NULL,
	[PaymentMethod] [varchar](30) NOT NULL,
	[CreatedAt] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[OrderKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[OrderID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[FactOrders] ADD  DEFAULT (sysdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[FactOrders]  WITH CHECK ADD  CONSTRAINT [FK_FactOrders_Customer] FOREIGN KEY([CustomerKey])
REFERENCES [dbo].[DimCustomer] ([CustomerKey])
GO
ALTER TABLE [dbo].[FactOrders] CHECK CONSTRAINT [FK_FactOrders_Customer]
GO
ALTER TABLE [dbo].[FactOrders]  WITH CHECK ADD  CONSTRAINT [FK_FactOrders_Date] FOREIGN KEY([OrderDateKey])
REFERENCES [dbo].[DimDate] ([DateKey])
GO
ALTER TABLE [dbo].[FactOrders] CHECK CONSTRAINT [FK_FactOrders_Date]
GO
ALTER TABLE [dbo].[FactOrders]  WITH CHECK ADD  CONSTRAINT [CK_FactOrders_Payment] CHECK  (([PaymentMethod]='Net Banking' OR [PaymentMethod]='COD' OR [PaymentMethod]='Card' OR [PaymentMethod]='UPI'))
GO
ALTER TABLE [dbo].[FactOrders] CHECK CONSTRAINT [CK_FactOrders_Payment]
GO
ALTER TABLE [dbo].[FactOrders]  WITH CHECK ADD  CONSTRAINT [CK_FactOrders_Status] CHECK  (([OrderStatus]='Cancelled' OR [OrderStatus]='Processing' OR [OrderStatus]='Shipped' OR [OrderStatus]='Delivered'))
GO
ALTER TABLE [dbo].[FactOrders] CHECK CONSTRAINT [CK_FactOrders_Status]
GO
