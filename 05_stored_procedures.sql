-- Create new invoice
CREATE PROCEDURE sp_CreateInvoice
    @InvoiceID INT,
    @InvoiceDate DATE,
    @EmployeeID INT,
    @CustomerID INT
AS
BEGIN
    INSERT INTO Invoices (InvoiceID, InvoiceDate, EmployeeID, CustomerID)
    VALUES (@InvoiceID, @InvoiceDate, @EmployeeID, @CustomerID);
END;
GO

-- Add invoice detail
CREATE PROCEDURE sp_AddInvoiceDetail
    @InvoiceID INT,
    @ProductID INT,
    @Quantity INT,
    @UnitPrice FLOAT
AS
BEGIN
    INSERT INTO InvoiceDetails (InvoiceID, ProductID, Quantity, UnitPrice)
    VALUES (@InvoiceID, @ProductID, @Quantity, @UnitPrice);
END;
GO

-- Calculate total invoice amount
CREATE PROCEDURE sp_GetInvoiceTotal
    @InvoiceID INT
AS
BEGIN
    SELECT SUM(Quantity * UnitPrice) AS TotalAmount
    FROM InvoiceDetails
    WHERE InvoiceID = @InvoiceID;
END;
GO