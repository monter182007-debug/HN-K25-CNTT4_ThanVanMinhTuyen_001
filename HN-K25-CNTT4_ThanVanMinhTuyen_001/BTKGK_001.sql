-- Tao database
create database studio_management;
use studio_management;

-- Tao bang
create table Creator(
	creator_id varchar(5) not null primary key,
    creator_name varchar(100) not null,
    creator_email varchar(100) not null unique,
    creator_phone varchar(15) not null unique,
    creator_platform varchar(50)
);    

create table Studio(
	studio_id varchar(5) not null primary key,
    studio_name varchar(100) not null,
    studio_location varchar(100) not null,
    hourly_price decimal(10,2) not null,
    studio_status varchar(20) not null
);

create table LiveSession(
	session_id int primary key auto_increment not null,
    creator_id varchar(5) not null,
    foreign key(creator_id) references Creator(creator_id),
    studio_id varchar(5) not null,
    foreign key(studio_id) references Studio(studio_id),
    session_date date not null,
    duration_hours int not null
);

create table Payment(
	payment_id int primary key not null auto_increment,
    session_id int not null,
    foreign key(session_id) references LiveSession(session_id),
    payment_method varchar(50) not null,
    payment_amount decimal(10,2),
    payment_date date not null
);

-- Chen du lieu
insert into Creator
values ('CR01','Nguyen Van A','a@live.com','0901111111','Tiktok'),
('CR02','Tran Thi B','b@live.com','09022222222','Youtube'),
('CR03','Le Minh C','c@live.com','0903333333','Facebook'),
('CR04','Pham Thi D','d@live.com','0904444444','Tiktok'),
('CR05','Vu Hoang E','e@live.com','0905555555','ShoppeLive');

insert into Studio
values('ST01','Studio A','Ha Noi',20.00,'Available'),
     ('ST02','Studio B','HCM',25.00,'Available'),
     ('ST03','Studio C','Danang',30.00,'Booked'),
     ('ST04','Studio D','Ha Noi',22.00,'Available'),
     ('ST05','Studio E','Can Tho',18.00,'Maintance');
 
insert into LiveSession
values(1,'CR01','ST01','2025-05-01',3),
(2,'CR02','ST02','2025-05-02',4),
(3,'CR03','ST03','2025-05-03',2),
(4,'CR01','ST04','2025-05-04',5),
(5,'CR05','ST02','2025-05-05',1);

insert into Payment
values(1,1,'Cash',60.00,'2025-05-01'),
(2,2,'Credit Card',100.00,'2025-05-02'),
(3,3,'Bank Transfer',60.00,'2025-05-03'),
(4,4,'Credit Card',110.00,'2025-05-04'),
(5,5,'Cash',25.00,'2025-05-05');

-- Cap nhat 
update Creator
set creator_platform = 'YouTube'
where creator_id = 'CR03';

update Studio
set studio_status='Available' 
where studio_id = 'ST05';

update Studio
set hourly_price = hourly_price*0.9
where studio_id='ST05';

-- Xoa du lieu
delete from Payment 
where payment_method='Cash' and payment_date <'2025-05-03';

-- Truy van du lieu co ban
-- 2.6
 select * 
 from Studio
 where studio_status='Available' and hourly_price > 20;
 
 -- 2.7
 select creator_name , creator_phone
 from Creator
 where creator_platform='Tiktok';
 
 -- 2.8
select studio_id,studio_name,hourly_price
from Studio 
order by hourly_price desc;

-- 2.9
select *
from Payment 
where payment_method = 'Credit Card'
limit 3;

-- 2.10
select creator_id,creator_name
from Creator 
limit 2 offset 2;

-- Truy van nang cao
-- 3.1
select l.session_id,
	c.creator_id,
    c.creator_name,
	s.studio_name,
    l.duration_hours,
    p.payment_amount
from LiveSession l
join Creator c on l.creator_id = c.creator_id
join Studio s on l.studio_id = s.studio_id
join Payment p on p.session_id= l.session_id;

-- 3.2 
select s.studio_id,s.studio_name , count(l.studio_id) as 'So lan su dung'
from Studio s
left join LiveSession l on l.studio_id = s.studio_id
group by s.studio_id,s.studio_name;

-- 3.4
select c.creator_id,c.creator_name, count(l.creator_id) as 'So session'
from Creator c
join LiveSession l on l.creator_id = c.creator_id
group by c.creator_id,c.creator_name
having count(l.creator_id) >=2;

-- 3.5
select studio_name,hourly_price
from Studio 
where hourly_price >(
	select avg(hourly_price)
    from Studio
);

-- 3.7
select l.session_id,
c.creator_name,
s.studio_name,
p.payment_method,
p.payment_amount
from LiveSession l
join Creator c on l.creator_id = c.creator_id
join Studio s on l.studio_id = s.studio_id
join Payment p on p.session_id= l.session_id;

-- 3.3
select p.payment_method, sum(p.payment_amount) as 'Tong doanh thu'
from Payment p
group by p.payment_method;







