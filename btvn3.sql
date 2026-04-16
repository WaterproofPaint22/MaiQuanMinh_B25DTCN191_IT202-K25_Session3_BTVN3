create table customers (
    customerid int primary key identity (1,1),
    fullName varchar(100),
    email varchar(100),
    city varchar(50),
    lastPurchaseDate date,
    status varchar(20),
    gender varchar(10),
    dateOfBirth date,
    points int,
    address varchar(255)
);

insert into customers (fullName, email, city, lastPurchaseDate, status)
values
(N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'),
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active'),
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'),
(N'Phạm Minh D', 'dpm@gmail.com', N'Hà Nội', '2024-12-01', 'Locked');
(N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active');

select fullName, email
from customers
where city = N'Hà Nội'
and lastPurchaseDate <= '2026-04-01'
and email is not null
and status= 'Active';