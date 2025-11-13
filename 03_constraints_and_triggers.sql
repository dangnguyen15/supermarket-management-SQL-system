ALTER TABLE Suppliers
ADD CONSTRAINT DF_Suppliers_Phone DEFAULT 'NotProvided' FOR Phone;

ALTER TABLE Products
ADD CONSTRAINT CK_Products_Price CHECK (Price > 0);

ALTER TABLE InvoiceDetails
ADD CONSTRAINT CK_InvoiceDetails_Quantity CHECK (Quantity > 0);

ALTER TABLE Employees
ADD CONSTRAINT CK_Employees_Name CHECK (LEN(EmployeeName) >= 2);

ALTER TABLE Customers
ADD CONSTRAINT CK_Customers_Phone CHECK (Phone LIKE '0%');

ALTER TABLE Invoices
ADD CONSTRAINT CK_Invoices_Date CHECK (InvoiceDate <= GETDATE());

-- Trigger: Ensure product price > 0
CREATE TRIGGER trg_ProductPriceValid
ON Products
FOR INSERT
AS
BEGIN
    IF EXISTS (SELECT * FROM inserted WHERE Price <= 0)
    BEGIN
        RAISERROR('Product price must be greater than 0', 16, 1);
        ROLLBACK;
    END
END;
GO

-- Trigger: Warn if quantity > 100
CREATE TRIGGER trg_QuantityWarning
ON InvoiceDetails
AFTER INSERT
AS
BEGIN
    IF EXISTS (SELECT * FROM inserted WHERE Quantity > 100)
    BEGIN
        RAISERROR('Warning: Quantity over 100 items in a single invoice!', 10, 1);
    END
END;
GO