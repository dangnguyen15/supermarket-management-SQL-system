-- Views
CREATE VIEW v_RevenueByEmployee AS
SELECT e.EmployeeName, SUM(d.Quantity * d.UnitPrice) AS TotalRevenue
FROM Employees e
JOIN Invoices i ON e.EmployeeID = i.EmployeeID
JOIN InvoiceDetails d ON d.InvoiceID = i.InvoiceID
GROUP BY e.EmployeeName;

CREATE VIEW v_ProductByShelf AS
SELECT s.ShelfName, p.ProductName
FROM Products p
JOIN Product_Shelf ps ON p.ProductID = ps.ProductID
JOIN Shelves s ON ps.ShelfID = s.ShelfID;

CREATE VIEW v_InvoiceDetails AS
SELECT i.InvoiceID, c.FullName, p.ProductName, d.Quantity, d.UnitPrice,
       (d.Quantity * d.UnitPrice) AS Total
FROM Invoices i
JOIN InvoiceDetails d ON i.InvoiceID = d.InvoiceID
JOIN Products p ON d.ProductID = p.ProductID
JOIN Customers c ON i.CustomerID = c.CustomerID;

CREATE VIEW v_SupplierContact AS
SELECT SupplierName, Phone FROM Suppliers;

CREATE VIEW v_SoldQuantity AS
SELECT p.ProductName, SUM(d.Quantity) AS TotalSold
FROM Products p
JOIN InvoiceDetails d ON d.ProductID = p.ProductID
GROUP BY p.ProductName;

-- Indexes
CREATE INDEX idx_ProductName ON Products(ProductName);
CREATE INDEX idx_InvoiceDate ON Invoices(InvoiceDate);
CREATE INDEX idx_Invoice_Employee ON Invoices(EmployeeID);
CREATE INDEX idx_Invoice_Customer ON Invoices(CustomerID);
CREATE INDEX idx_Supplier_Name ON Suppliers(SupplierName);