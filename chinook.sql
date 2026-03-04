create database Chinook

select * from InvoiceLine
select * from Invoice
select * from Customer

-- Retrieve all invoices for a specific customer.
select * from Invoice
where CustomerId = 1


--List all invoice lines along with their corresponding invoice and customer information.
select IL.*, I.InvoiceDate, C.FirstName, C.LastName
from InvoiceLine IL
join Invoice I on IL.InvoiceId = I.InvoiceId
join Customer C on I.CustomerId = C.CustomerId;

--Calculate total invoice amount per customer.
select CustomerId, sum(total) as total_spent
from Invoice
group by CustomerId
order by total_spent desc;

-- Retrieve the top 5 customers by total spending.
select top 5 CustomerId, sum(total) as total_spent
from Invoice
group by CustomerId
order by total_spent;

-- Count the number of invoices per customer.
select CustomerId, count(InvoiceId) as number_of_invoices
from Invoice 
group by CustomerId;

--Calculate total quantity of tracks sold per invoice.
select InvoiceId, sum(Quantity) as total_Quantity
from InvoiceLine
group by InvoiceId
order by total_Quantity desc;

--Retrieve all invoices where the total amount exceeds $50.
select * from Invoice 
where Total > 50;

-- Identify the customer who purchased the most tracks overall.
select I.CustomerId, C.FirstName, C.LastName, sum(IL.Quantity) as total_tracks
from InvoiceLine IL
join Invoice I on IL.InvoiceId = I.InvoiceId
join Customer C on I.CustomerId = C.CustomerId
group by I.CustomerId ,C.FirstName, C.LastName
order by total_tracks desc;

-- List all invoices along with the number of items in each invoice.SELECT InvoiceId, COUNT(InvoiceLineId) AS NumberOfItems
select InvoiceId, count (InvoiceLineId) as number_of_items
from InvoiceLine
group by InvoiceId
order by number_of_items desc;







































