-- Increase price of all products from one supplier by 10%
UPDATE p
SET p.Price = p.Price * 1.10
FROM Products p
JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE s.SupplierName = N'Vinamilk';

-- Top 3 customers by purchase amount in June 2025
SELECT TOP 3
    c.FullName,
    SUM(d.Quantity * d.UnitPrice) AS TotalSpent
FROM Customers c
JOIN Invoices i ON c.CustomerID = i.CustomerID
JOIN InvoiceDetails d ON i.InvoiceID = d.InvoiceID
WHERE i.InvoiceDate BETWEEN '2025-06-01' AND '2025-06-30'
GROUP BY c.FullName
ORDER BY TotalSpent DESC;
