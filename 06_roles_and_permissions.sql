CREATE ROLE Role_Employee;
CREATE ROLE Role_Manager;

-- Employee role
GRANT SELECT ON Products TO Role_Employee;
GRANT SELECT ON Customers TO Role_Employee;
GRANT SELECT, INSERT ON Invoices TO Role_Employee;
GRANT SELECT, INSERT ON InvoiceDetails TO Role_Employee;
GRANT EXECUTE ON sp_CreateInvoice TO Role_Employee;
GRANT EXECUTE ON sp_AddInvoiceDetail TO Role_Employee;
GRANT EXECUTE ON sp_GetInvoiceTotal TO Role_Employee;

-- Manager role
GRANT SELECT, INSERT, UPDATE, DELETE ON Suppliers TO Role_Manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON Products TO Role_Manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON Shelves TO Role_Manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON Employees TO Role_Manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON Customers TO Role_Manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON Invoices TO Role_Manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON InvoiceDetails TO Role_Manager;

GRANT EXECUTE ON sp_CreateInvoice TO Role_Manager;
GRANT EXECUTE ON sp_AddInvoiceDetail TO Role_Manager;
GRANT EXECUTE ON sp_GetInvoiceTotal TO Role_Manager;