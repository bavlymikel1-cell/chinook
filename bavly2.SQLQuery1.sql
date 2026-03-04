create database chinook
--1 Retrieve all records from the Customer table
SELECT * FROM Customer

--2 Retrieve all invoices for a specific customer
SELECT * FROM Invoice 
WHERE CustomerId = 5

--3 List all invoice lines along with their corresponding invoice and customer information
SELECT IL.*, I.InvoiceDate, C.FirstName, C.LastName 
FROM InvoiceLine IL
JOIN Invoice I ON IL.InvoiceId = I.InvoiceId
JOIN Customer C ON I.CustomerId = C.CustomerId;

--4 Calculate total invoice amount per customer
SELECT CustomerId, SUM(Total) AS TotalSpent
FROM Invoice
GROUP BY CustomerId;

--5 Retrieve the top 5 customers by total spending
select top 5 CustomerId ,SUM(Total) AS TotalSpent
FROM Invoice
GROUP BY CustomerId
ORDER BY TotalSpent DESC

--6 Count the number of invoices per customer
select CustomerId, COUNT(InvoiceId) AS NumberOfInvoices
FROM Invoice
GROUP BY CustomerId;

--7 Calculate total quantity of tracks sold per invoice
SELECT InvoiceId, SUM(Quantity) AS TotalQuantity
FROM InvoiceLine
GROUP BY InvoiceId;

--8 Retrieve all invoices where the total amount exceeds $50.
SELECT * FROM Invoice 
WHERE Total > 50;

--9 dentify the customer who purchased the most tracks overall
SELECT I.CustomerId, C.FirstName, C.LastName, SUM(IL.Quantity) AS TotalTracks
FROM InvoiceLine IL
JOIN Invoice I ON IL.InvoiceId = I.InvoiceId
JOIN Customer C ON I.CustomerId = C.CustomerId
GROUP BY I.CustomerId ,C.FirstName, C.LastName
ORDER BY TotalTracks DESC

--10 List all invoices along with the number of items in each invoice
SELECT InvoiceId, COUNT(InvoiceLineId) AS NumberOfItems
FROM InvoiceLine
GROUP BY InvoiceId;