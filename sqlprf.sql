create database prf;
use prf;
CREATE TABLE venues(
venueid int primary key,
venuename varchar(20),
venuelocation varchar(20),
capacity int);

CREATE TABLE organizer(
organizerid int primary key,
organizername varchar(20),
contactemail varchar(20),
phonenumber varchar(10));

CREATE TABLE attendees(
attendeeid int primary key,
name varchar(20),
email varchar(20),
phonenumber varchar (10));

CREATE TABLE events(
eventid int primary key,
eventname varchar(20),
eventdate date,
venueid int,
foreign key (venueid) references venues(venueid)
on delete set null,
organizerid int,
foreign key (organizerid) references organizer(organizerid)
on delete set null,
ticketprice int,
totalseats int,
availableseats int);

CREATE TABLE tickets(
ticketid int primary key,
eventid int,
foreign key (eventid) references events(eventid)
on delete set null,
attendeeid int,
foreign key (attendeeid) references attendees(attendeeid)
on delete set null,
bookingdate date,
status varchar(10));

CREATE TABLE payments(
paymentid int primary key,
ticketid int,
foreign key (ticketid) references tickets (ticketid)
on delete set null,
amountpaid int,
payments_status varchar(10),
paymentdate date);

INSERT INTO venues VALUES
(1,'Grand Palace','Ahmedabad',500),
(2,'Royal Garden','Surat',300),
(3,'City Hall','Vadodara',200),
(4,'Sky Convention','Mumbai',800),
(5,'Green Resort','Pune',400),
(6,'Ocean View','Goa',600),
(7,'Dream Arena','Rajkot',350),
(8,'Silver Palace','Delhi',700),
(9,'Star Convention','Jaipur',450),
(10,'Lake Resort','Udaipur',550),
(11,'Metro Hall','Bangalore',900),
(12,'Sunset Arena','Hyderabad',650),
(13,'Royal Banquet','Chennai',350),
(14,'Diamond Club','Kolkata',400),
(15,'Elite Center','Indore',500),
(16,'Pearl Garden','Nagpur',300),
(17,'Global Arena','Lucknow',1000);


INSERT INTO organizer VALUES
(101,'Rahul Sharma','rahul@gmail.com','9876543210'),
(102,'Priya Patel','priya@gmail.com','9876543211'),
(103,'Amit Shah','amit@gmail.com','9876543212'),
(104,'Neha Verma','neha@gmail.com','9876543213'),
(105,'Karan Mehta','karan@gmail.com','9876543214'),
(106,'Pooja Singh','pooja@gmail.com','9876543215'),
(107,'Ramesh Gupta','ramesh@gmail.com','9876500016'),
(108,'Simran Kaur','simran@gmail.com','9876500017'),
(109,'Vijay Rao','vijay@gmail.com','9876500018'),
(110,'Ankit Jain','ankit@gmail.com','9876500019'),
(111,'Divya Shah','divya@gmail.com','9876500020'),
(112,'Harsh Patel','harsh@gmail.com','9876500021'),
(113,'Nisha Roy','nisha@gmail.com','9876500022'),
(114,'Sahil Khan','sahil@gmail.com','9876500023'),
(115,'Mehul Desai','mehul@gmail.com','9876500024'),
(116,'Isha Mehta','isha2@gmail.com','9876500025');

INSERT INTO attendees VALUES
(201,'Arjun','arjun@gmail.com','9876500001'),
(202,'Riya','riya@gmail.com','9876500002'),
(203,'Vikram','vikram@gmail.com','9876500003'),
(204,'Sneha','sneha@gmail.com','9876500004'),
(205,'Rohit','rohit@gmail.com','9876500005'),
(206,'Anjali','anjali@gmail.com','9876500006'),
(207,'Mohit','mohit@gmail.com','9876500007'),
(208,'Kavya','kavya@gmail.com','9876500008'),
(209,'Dev','dev@gmail.com','9876500009'),
(210,'Meera','meera@gmail.com','9876500010'),
(211,'Jay','jay@gmail.com','9876500011'),
(212,'Isha','isha@gmail.com','9876500012'),
(213,'Manav','manav@gmail.com','9876500013'),
(214,'Tina','tina@gmail.com','9876500014'),
(215,'Akash','akash@gmail.com','9876500015'),
(216,'Aarav','aarav@gmail.com','9876500026'),
(217,'Sana','sana@gmail.com','9876500027'),
(218,'Dhruv','dhruv@gmail.com','9876500028'),
(219,'Kiara','kiara@gmail.com','9876500029'),
(220,'Yash','yash@gmail.com','9876500030'),
(221,'Pari','pari@gmail.com','9876500031'),
(222,'Kabir','kabir@gmail.com','9876500032'),
(223,'Aanya','aanya@gmail.com','9876500033'),
(224,'Reyansh','reyansh@gmail.com','9876500034'),
(225,'Myra','myra@gmail.com','9876500035'),
(226,'Ishaan','ishaan@gmail.com','9876500036'),
(227,'Sara','sara@gmail.com','9876500037'),
(228,'Vivaan','vivaan@gmail.com','9876500038'),
(229,'Avni','avni@gmail.com','9876500039'),
(230,'Aditya','aditya@gmail.com','9876500040'),
(231,'Rhea','rhea@gmail.com','9876500041'),
(232,'Krish','krish@gmail.com','9876500042'),
(233,'Tara','tara@gmail.com','9876500043'),
(234,'Om','om@gmail.com','9876500044'),
(235,'Diya','diya@gmail.com','9876500045'),
(236,'Parth','parth@gmail.com','9876500046'),
(237,'Mira','mira@gmail.com','9876500047'),
(238,'Devansh','devansh@gmail.com','9876500048'),
(239,'Anaya','anaya@gmail.com','9876500049'),
(240,'Rudra','rudra@gmail.com','9876500050');

INSERT INTO events VALUES
(1,'Music Festival','2026-01-15',1,101,1500,500,120),
(2,'Tech Conference','2026-01-20',2,102,2000,300,50),
(3,'Food Carnival','2026-02-05',3,103,500,200,80),
(4,'Dance Show','2026-02-15',4,101,1000,800,300),
(5,'Business Summit','2026-03-10',5,104,2500,400,100),
(6,'Comedy Night','2026-03-20',1,105,800,500,250),
(7,'Art Exhibition','2026-04-05',6,102,300,600,400),
(8,'Sports Event','2026-04-15',7,106,1200,350,100),
(9,'Startup Meetup','2026-05-01',2,103,1000,300,0),
(10,'Gaming Expo','2026-05-15',4,105,1800,800,600),
(11,'Coding Workshop','2026-06-01',8,107,1200,700,450),
(12,'Fashion Show','2026-06-10',9,108,1800,450,100),
(13,'Startup Expo','2026-06-15',10,109,2200,550,200),
(14,'Music Concert','2026-06-20',11,110,2500,900,600),
(15,'Food Festival','2026-07-01',12,111,700,650,300),
(16,'Business Meetup','2026-07-05',13,112,1500,350,50),
(17,'Photography Expo','2026-07-10',14,113,900,400,150),
(18,'Cricket Tournament','2026-07-15',15,114,1000,500,250),
(19,'Gaming Tournament','2026-07-20',16,115,1300,300,0),
(20,'Tech Summit','2026-08-01',17,116,3000,1000,500),
(21,'Dance Festival','2026-08-05',1,107,1100,500,200),
(22,'Career Fair','2026-08-10',2,108,500,300,100),
(23,'Science Expo','2026-08-15',3,109,800,200,50),
(24,'Book Exhibition','2026-08-20',4,110,400,800,600),
(25,'AI Conference','2026-09-01',5,111,3500,400,150),
(26,'Yoga Festival','2026-09-05',6,112,600,600,300),
(27,'Business Expo','2026-09-10',7,113,2000,350,100),
(28,'Film Festival','2026-09-15',8,114,1600,700,400),
(29,'Design Workshop','2026-09-20',9,115,1000,450,200),
(30,'Innovation Day','2026-10-01',10,116,2800,550,250);

INSERT INTO tickets VALUES
(1001,1,201,'2026-01-01','Booked'),
(1002,1,202,'2026-01-02','Booked'),
(1003,1,203,'2026-01-03','Cancelled'),
(1004,2,201,'2026-01-05','Booked'),
(1005,2,204,'2026-01-06','Booked'),
(1006,2,205,'2026-01-07','Pending'),
(1007,3,206,'2026-01-10','Booked'),
(1008,3,207,'2026-01-11','Booked'),
(1009,3,208,'2026-01-12','Cancelled'),
(1010,4,202,'2026-01-15','Booked'),
(1011,4,209,'2026-01-16','Booked'),
(1012,4,210,'2026-01-17','Pending'),
(1013,5,211,'2026-02-01','Booked'),
(1014,5,212,'2026-02-02','Booked'),
(1015,5,213,'2026-02-03','Cancelled'),
(1016,6,201,'2026-02-10','Booked'),
(1017,6,214,'2026-02-11','Booked'),
(1018,7,215,'2026-02-15','Booked'),
(1019,7,203,'2026-02-16','Booked'),
(1020,8,204,'2026-03-01','Pending'),
(1021,8,205,'2026-03-02','Booked'),
(1022,9,206,'2026-03-05','Cancelled'),
(1023,10,207,'2026-03-10','Booked'),
(1024,10,208,'2026-03-11','Booked'),
(1025,10,209,'2026-03-12','Pending'),
(1026,11,216,'2026-05-01','Booked'),
(1027,11,217,'2026-05-02','Booked'),
(1028,12,218,'2026-05-03','Pending'),
(1029,12,219,'2026-05-04','Booked'),
(1030,13,220,'2026-05-05','Booked'),
(1031,13,221,'2026-05-06','Cancelled'),
(1032,14,222,'2026-05-07','Booked'),
(1033,14,223,'2026-05-08','Booked'),
(1034,15,224,'2026-05-09','Pending'),
(1035,15,225,'2026-05-10','Booked'),
(1036,16,226,'2026-05-11','Booked'),
(1037,16,227,'2026-05-12','Cancelled'),
(1038,17,228,'2026-05-13','Booked'),
(1039,17,229,'2026-05-14','Booked'),
(1040,18,230,'2026-05-15','Pending'),
(1041,18,231,'2026-05-16','Booked'),
(1042,19,232,'2026-05-17','Booked'),
(1043,19,233,'2026-05-18','Cancelled'),
(1044,20,234,'2026-05-19','Booked'),
(1045,20,235,'2026-05-20','Booked'),
(1046,21,236,'2026-05-21','Booked'),
(1047,21,237,'2026-05-22','Pending'),
(1048,22,238,'2026-05-23','Booked'),
(1049,22,239,'2026-05-24','Booked'),
(1050,23,240,'2026-05-25','Cancelled'),
(1051,24,216,'2026-05-26','Booked'),
(1052,25,217,'2026-05-27','Booked'),
(1053,26,218,'2026-05-28','Pending'),
(1054,27,219,'2026-05-29','Booked'),
(1055,28,220,'2026-05-30','Booked');


INSERT INTO payments VALUES
(501,1001,1500,'Paid','2026-01-01'),
(502,1002,1500,'Paid','2026-01-02'),
(503,1003,0,'Refunded','2026-01-04'),
(504,1004,2000,'Paid','2026-01-05'),
(505,1005,2000,'Paid','2026-01-06'),
(506,1006,0,'Pending','2026-01-07'),
(507,1007,500,'Paid','2026-01-10'),
(508,1008,500,'Paid','2026-01-11'),
(509,1009,0,'Refunded','2026-01-13'),
(510,1010,1000,'Paid','2026-01-15'),
(511,1011,1000,'Paid','2026-01-16'),
(512,1012,0,'Pending','2026-01-17'),
(513,1013,2500,'Paid','2026-02-01'),
(514,1014,2500,'Paid','2026-02-02'),
(515,1015,0,'Refunded','2026-02-04'),
(516,1016,800,'Paid','2026-02-10'),
(517,1017,800,'Paid','2026-02-11'),
(518,1018,300,'Paid','2026-02-15'),
(519,1019,300,'Paid','2026-02-16'),
(520,1020,0,'Pending','2026-03-01'),
(521,1021,1200,'Paid','2026-03-02'),
(522,1022,0,'Refunded','2026-03-05'),
(523,1023,1800,'Paid','2026-03-10'),
(524,1024,1800,'Paid','2026-03-11'),
(525,1025,0,'Pending','2026-03-12'),
(526,1026,1200,'Paid','2026-05-01'),
(527,1027,1200,'Paid','2026-05-02'),
(528,1028,0,'Pending','2026-05-03'),
(529,1029,1800,'Paid','2026-05-04'),
(530,1030,2200,'Paid','2026-05-05'),
(531,1031,0,'Refunded','2026-05-07'),
(532,1032,2500,'Paid','2026-05-07'),
(533,1033,2500,'Paid','2026-05-08'),
(534,1034,0,'Pending','2026-05-09'),
(535,1035,700,'Paid','2026-05-10'),
(536,1036,1500,'Paid','2026-05-11'),
(537,1037,0,'Refunded','2026-05-13'),
(538,1038,900,'Paid','2026-05-13'),
(539,1039,900,'Paid','2026-05-14'),
(540,1040,0,'Pending','2026-05-15'),
(541,1041,1000,'Paid','2026-05-16'),
(542,1042,1300,'Paid','2026-05-17'),
(543,1043,0,'Refunded','2026-05-19'),
(544,1044,3000,'Paid','2026-05-19'),
(545,1045,3000,'Paid','2026-05-20'),
(546,1046,1100,'Paid','2026-05-21'),
(547,1047,0,'Pending','2026-05-22'),
(548,1048,500,'Paid','2026-05-23'),
(549,1049,500,'Paid','2026-05-24'),
(550,1050,0,'Refunded','2026-05-26'),
(551,1051,400,'Paid','2026-05-26'),
(552,1052,3500,'Paid','2026-05-27'),
(553,1053,0,'Pending','2026-05-28'),
(554,1054,2000,'Paid','2026-05-29'),
(555,1055,1600,'Paid','2026-05-30');


insert into venues values (20,'Grand Palace','Ahmedabad',300);
update venues 
set venuelocation='dahod'
where venueid=20;
delete from venues where venueid=20;

select * from venues;
select * from venues where venuelocation='Ahmedabad';

INSERT INTO organizer VALUES
(199,'Rahul Sharma','rahul@gmail.com','9876543210');

update organizer
set organizername='mohit sharma'
where organizerid=199;

delete from organizer where organizerid=199;

select * from organizer;
select * from organizer where organizerid=105;

INSERT INTO attendees VALUES
(299,'Arjun','arjun@gmail.com','9876500001');

update attendees 
set name='aryan'
where attendeeid=299;

delete from attendees where attendeeid=299;

INSERT INTO events VALUES
(31,'Music Festival','2026-01-15',1,101,1500,500,120);

update events
set eventname='holi festival'
where eventid=31;

delete from events where eventid=31;

select * from events;
select * from events where eventid=20;

INSERT INTO tickets VALUES
(1080,1,201,'2026-01-01','Booked');

update tickets
set bookingdate='2026-03-03'
where ticketid=1080;

delete from tickets where ticketid=1080;

select * from tickets;
select * from tickets where status='Booked';

INSERT INTO payments VALUES
(560,1001,1500,'Paid','2026-01-01');

update payments
set payments_status='Pending'
where paymentid=560;

delete from payments where paymentid =560;

select * from payments;
select * from payments where payments_status='Paid';


select venuename,venuelocation from venues
join events on venues.venueid=events.venueid
where venuelocation='Surat' and eventdate >= current_date();

select eventname,sum(ticketprice) as tprice from events
join tickets on events.eventid=tickets.eventid
where tickets.status ='Booked'
group by eventname
order by tprice desc
limit 5;

select name from attendees
join tickets on attendees.attendeeid=tickets.attendeeid
where tickets.bookingdate>= subdate(current_date(), interval 7 day);

select eventid,eventname from events
where eventdate between '2026-01-01' and '2026-01-31'
and totalseats/2<availableseats;

select distinct(name) from attendees
join tickets on attendees.attendeeid=tickets.attendeeid
left join payments on tickets.ticketid=payments.ticketid
where payments.payments_status='Pending' and tickets.status='booked';

select eventname from events 
right join tickets on events.eventid=tickets.eventid
where tickets.status<>'booked';

select * from events 
order by eventdate;

select events.eventid,count(attendees.attendeeid) from attendees
join tickets on attendees.attendeeid=tickets.attendeeid
join events on tickets.eventid=events.eventid
group by events.eventid;

select events.eventid,coalesce(sum(amountpaid),0) as total from events
left join tickets on events.eventid=tickets.eventid
left join payments on tickets.ticketid=payments.ticketid
group by events.eventid;

select sum(amountpaid) as total from events
left join tickets on events.eventid=tickets.eventid
left join payments on tickets.ticketid=payments.ticketid;

select events.eventid,count(attendees.attendeeid) as hn from events
left join tickets on events.eventid=tickets.eventid
left join attendees on tickets.attendeeid=attendees.attendeeid
group by events.eventid
having hn=(select max(yem.aid) from (select count(attendees.attendeeid) as aid from events 
left join tickets on events.eventid=tickets.eventid
left join attendees on tickets.attendeeid=attendees.attendeeid
group by events.eventid) as yem);

ALTER TABLE tickets
ADD CONSTRAINT unique_attendee_event
UNIQUE (attendeeid, eventid);

alter table payments
add constraint uni
foreign key (ticketid) references tickets(ticketid);

select * from events 
join venues on events.venueid=venues.venueid;

select * from attendees 
left join tickets on attendees.attendeeid=tickets.attendeeid
left join payments on tickets.ticketid=payments.ticketid
where tickets.status='booked' and ((payments.payments_status<>'paid') or (payments.payments_status is null));

select events.eventid from events
left join tickets on events.eventid=tickets.eventid
where tickets.ticketid is null;

select attendees.attendeeid from attendees
left join tickets on attendees.attendeeid=tickets.attendeeid
where tickets.ticketid is null
union
select attendees.attendeeid from attendees
right join tickets on attendees.attendeeid=tickets.attendeeid
where tickets.ticketid is null;

select attendees.attendeeid from attendees
left join tickets on attendees.attendeeid=tickets.attendeeid
where tickets.ticketid is null
union
select attendees.attendeeid from attendees
right join tickets on attendees.attendeeid=tickets.attendeeid
where attendees.attendeeid is null;

select e.eventid,sum(amountpaid) as df from events e
left join tickets on e.eventid=tickets.eventid
left join payments p on tickets.ticketid=p.ticketid
group by e.eventid
having df>(select avg(totalr) from(select e2.eventid,sum(p2.amountpaid) as totalr from events e2
left join tickets on e2.eventid=tickets.eventid
left join payments p2 on tickets.ticketid=p2.ticketid
group by e2.eventid) as temp);

select * from attendees
left join tickets on attendees.attendeeid=tickets.attendeeid
where attendees.attendeeid in (select attendeeid from tickets where status='booked' group by attendeeid having count(distinct eventid)>1);

select * from organizer
left join events on organizer.organizerid=events.organizerid
where organizer.organizerid in (select organizerid from events group by organizerid having count(eventid)>3);

select month(eventdate) as md,count(*) as cd from events
group by md;

select eventname,datediff(events.eventdate,current_date) from events;

select date_format(paymentdate,'%Y-%M-%D %H:%i:%S') from payments;

select upper(organizername) from organizer;

select trim(name) from attendees;

select coalesce(email,'not provided') as ce from attendees;

select eventname,sum(amountpaid) as pl,rank() over (order by sum(amountpaid) desc) as rak from events
left join tickets on events.eventid=tickets.eventid
left join payments on tickets.ticketid=payments.ticketid
group by eventname;

select sum(amountpaid) as rev from payments where payments_status='paid';

select events.eventid,count(distinct(attendees.attendeeid)) as total, 
sum(count(distinct attendees.attendeeid)) over(order by events.eventid) as rtotal from events
left join tickets on events.eventid=tickets.eventid
left join attendees on tickets.attendeeid=attendees.attendeeid
group by events.eventid;

select eventid,case
when availableseats < 0.2*totalseats then 'high demand'
when availableseats between 0.2*totalseats and 0.5*totalseats then 'moderate demand'
else 'low demand'
end as category
from events;

select paymentid,case
when payments_status='paid' then 'successful'
when payments_status='refunded' then 'failed'
else 'pending'
end as paycat
from payments;