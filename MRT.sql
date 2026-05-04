CREATE DATABASE METRORAIL
GO
USE METRORAIL
GO

CREATE TABLE Station(
Station_Id INT primary key,
Station_Name varchar(255),
location varchar(255),
Platform_Number INT
);
go
CREATE TABLE Route(
Route_Id INT primary key,
Route_Name varchar(255),
Starting_Route_Station INT,
Ending_Route_Station INT,
foreign key (Starting_Route_Station) references Station(Station_Id), 
foreign key (Ending_Route_Station) references Station(Station_Id)
);
go
CREATE TABLE Train(
Train_Id INT primary key,
Train_Name varchar(255),
type varchar(50),
Capacity INT,
);
go
CREATE TABLE Train_Sceduler(
Schedule_ID INT primary key,
 Train_Id INT,
 Arrival_Id INT,
 Departure_Id INT,
Arrival_Time varchar(50),
Departure_Time varchar(50),
foreign key (Train_Id) references Train(Train_Id),
foreign key (Arrival_Id) references Station(Station_id),
foreign key (Departure_Id) references Station(Station_id)
);
go
CREATE TABLE Train_Routes(
 Train_Id INT,
 Route_ID INT,
 primary key(Train_Id,Route_ID),
 foreign key (Train_ID) references Train(Train_Id),
 foreign key (Route_ID) references Route(Route_ID)
); 
go
CREATE Table Schedule(
Schedule_ID INT not null primary key,
Train_ID INT,
Station_ID INT,
Arrival_ID varchar(50),
departure_ID varchar(50),
foreign key (Train_ID) references Train(Train_Id),
foreign key (Station_ID) references Station(Station_Id)
);
go
CREATE Table Tickets(
Ticket_ID INT primary key,
Schedule_ID INT,
Passenger_Name varchar(100),
Seat_No INT,
Fare decimal(10,2),
foreign key (Schedule_ID) references Schedule(Schedule_ID)
);
go
CREATE Table Passenger(
Passenger_ID INT primary key,
Name varchar(100),
Email varchar(100),
address varchar(100),
phn_no varchar(20)
);
go
CREATE Table Passenger_Tickets(
Passenger_ID INT,
Ticket_ID INT,
primary key(Passenger_ID,Ticket_ID),
foreign key (Ticket_ID) references Tickets(Ticket_ID),
foreign key (Passenger_ID) references Passenger(Passenger_ID)
);
go
CREATE Table Passenger_Feedback(
Feedback_Id INT,
passenger_ID INT,
Feedback_text varchar(100),
Feedback_Date varchar(20),
foreign key (Passenger_ID) references Passenger(Passenger_ID)
);
go
CREATE Table Passes(
Pass_ID INT,
Pass_Type varchar(50),
Pass_Name varchar(100),
Validity varchar(100),
Price decimal(10,2),
Issue_date varchar(20),
Expire_Date varchar(20),
User_ID INT,
foreign key (User_ID) references passenger(Passenger_ID)
);
go
Insert into Station values
(1,'Uttara North','Uttara,Dhaka',3),
(2,'Uttara Center','Uttara,Dhaka',4),
(3,'Uttara South','Uttara,Dhaka',5),
(4,'Pallabi','Pallabi,Dhaka',6),
(5,'Mirpur 11','Mirpur,Dhaka',7),
(6,'Mirpur 10','Mirpur,Dhaka',8),
(7,'Kazipara','Kazipara,Dhaka',9),
(8,'Shewrapara','Shewrapara,dhaka',10),
(9,'Agargaon','Agargaon,Dhaka',11),
(10,'Bijoy Sarani','Bijoy Sarani,Dhaka',12),
(11,'Farmgate','Farmgate,Dhaka',13),
(12,'Karwan Bazar','Karwan Bajar,Dhaka',14),
(13,'Shahbag','Shahbag,Dhaka',15),
(14,'Dhaka University','Shahbag,Dhaka',16),
(15,'Bangladesh Secretariat','Abdul Gani Rd,Dhaka',17),
(16,'Motijheel','Motijheel,Dhaka',18);
go
Insert into Train values
(101,'Mahanagar Express','Shuttle',500),
(102,'Ekota Express','Local',450),
(103,'Tista Express','Shuttle',450),
(104,'Parabat Express','Shuttle',400),
(105,'Upukol Express','Shuttle',500),
(106,'Korotoa Express','Shuttle',550),
(107,'Jayantika Express','Shuttle',500),
(108,'Paharika Express','Shuttle',450),
(109,'Udyan Express','Shuttle',450),
(110,'Meghna Express','Shuttle',450),
(111,'Turna Express','Shuttle',450),
(112,'Agnibina Express','Local',450),
(113,'Egarosindhur Provati','Local',450),
(114,'Upoban Express','Local',450),
(115,'Brahmaputra Express','Local',450),
(116,'Jamuna Express','Local',450),
(117,'Egarosindhur Godhuli','Local',500),
(118,'Lalmoni Express','Local',500),
(119,'Drutojan Express','Shuttle',500),
(120,'Dolonchapa Express','Shuttle',500),
(121,'Rangpur Express','Shuttle',500),
(122,'Kalani Express','Shuttle',500),
(123,'Haor Express','Local',500),
(124,'Kishoreganj Express','Local',500),
(125,'Bijoy Express','Local',500),
(126,'Sonar Bangla Express','Shuttle',400),
(127,'Mohanganj Express','Shuttle',400),
(128,'Kapotaksha Express','Shuttle',400),
(129,'Sundarban Express','Shuttle',400),
(130,'Rupsha Express','Shuttle',400),
(131,'Barendra Express','Shuttle',500),
(132,'Titumir Express','Shuttle',500),
(133,'Simanta Express','Shuttle',500),
(134,'Silkcity Express','Shuttle',500),
(135,'Madhumati Express','Local',500),
(136,'Padma Express','Local',450),
(137,'Sagardari Express','Local',550),
(138,'Chittra Express','Local',400),
(139,'Nilsagar Express','Local',500),
(140,'Dhumketue Express','Local',550),
(141,'Sirajgonj Express','Local',450),
(142,'Kalukhali Vatiapara Express','Local',400),
(143,'Faridpur Express','Local',350),
(144,'Banalata Express','Shuttle',350),
(145,'Tungipara Express','Shuttle',500),
(146,'Panchagarh Express','Local',450),
(147,'Benapole Express','Shuttle',400),
(148,'Jamalpur Express','Shuttle',400);
go
Insert into Schedule values
(1,101,2,'08.00','10.00'),
(2,102,1,'09.00','11.00'),
(3,108,5,'10.00','12.00'),
(4,114,4,'11.00','12:30'),
(5,130,3,'08.00','10.00'),
(6,147,8,'11.00','01:30'),
(7,105,14,'08.00','09.00'),
(8,127,12,'10.00','11.00'),
(9,135,15,'08.00','11:30'),
(10,148,11,'03:00','05:00'),
(11,115,16,'11.00','01:30'),
(12,122,13,'09.00','11.00'),
(13,131,10,'08.00','10.00'),
(14,112,6,'12:30','02:30'),
(15,109,9,'11.00','11.30'),
(16,104,7,'08.00','10.00');
go
Insert into Tickets values
(1,1,'Mamun',10,50.50),
(2,2,'Lamia',20,60.10),
(3,3,'Alam',15,30.50),
(4,4,'Fuad',15,30.50),
(5,5,'Akash',25,12.50),
(6,6,'Maria',35,25.50),
(7,7,'Malek',30,30.50),
(8,8,'Hadi',24,40),
(9,9,'Abdullah',32,30),
(10,10,'Alamgir',12,25),
(11,11,'Khokon',13,50),
(12,12,'Hasan',14,65.50),
(13,13,'Murad',17,20.00),
(14,14,'Kayes',28,35.50),
(15,15,'Swaccha',37,45.00),
(16,16,'Mushfiqur',23,40.00);
go
Insert into Passenger values
(201,'Kayes','ka105@gamil.com','Mirpur','01765324281'),
(202,'Abdullah','ab34@gamil.com','Dhanmondi','01653427671'),
(203,'Mamun','abma304@gmail.com','Uttara','01671924549'),
(204,'Lamia','lamia@gmail.com','Farmgate','01999455667'),
(205,'Alam','alam35@gmail.com','Mirpur 10','01742535684'),
(206,'Fuad','fuad8836@gmail.com','Uttara','01695135744'),
(207,'Akash','akashcr@gmail.com','Uttara','01785265475'),
(208,'Maria','maria375@gmail.com','Motijheel','01963215987'),
(209,'Malek','malek@gmail.com','Uttara','01684268457'),
(210,'Hadi','hadimrh@gmail.com','Shahbag','01775963528'),
(211,'Alamgir','alamgir247@gmail.com','Mirpur 10','01854654321'),
(212,'Khokon','khokon2@gmail.com','Kazipara','01715935784'),
(213,'Hasan','hasan1@gmail.com','Pallabi','01753698742'),
(214,'Murad','murad11@gmail.com','Agargaon','01671931753'),
(215,'Swaccha','swaccha@gmai.com','Shewrapara','01775456998'),
(216,'Mushfiqur','musfiqur@gmail.com','Mirpur 11','01654785236');
go
Insert into Passenger_Tickets values
(201,1),
(202,2),
(203,3),
(204,4),
(205,5),
(206,6),
(207,7),
(208,8),
(209,9),
(210,10),
(211,11),
(212,12),
(213,13),
(214,14),
(215,15),
(216,16);
go
Insert into Passes values
(1,'MRT','CSE pass','30 days',500.00,'01.01.2024','02.02.2024',201),
(2,'MRT','CSE pass','30 days',500.00,'01.01.2024','02.02.2024',202),
(1,'MRT','BBA pass','30 days',500.00,'01.01.2024','02.02.2024',203),
(2,'MRT','EEE pass','30 days',500.00,'01.01.2024','02.02.2024',204),
(1,'MRT','CIVIL pass','30 days',400.00,'01.01.2024','02.02.2024',205),
(2,'MRT','EEE pass','30 days',500.00,'01.01.2024','02.02.2024',206),
(1,'MRT','CSE pass','30 days',500.00,'01.01.2024','02.02.2024',207),
(2,'MRT','EEE pass','30 days',500.00,'01.01.2024','02.02.2024',208),
(1,'MRT','CSE pass','30 days',500.00,'01.01.2024','02.02.2024',209),
(2,'MRT','BBA pass','30 days',500.00,'01.01.2024','02.02.2024',210),
(1,'MRT','CSE pass','30 days',500.00,'01.01.2024','02.02.2024',211),
(2,'MRT','EEE pass','30 days',500.00,'01.01.2024','02.02.2024',212),
(1,'MRT','CSE pass','30 days',500.00,'01.01.2024','02.02.2024',213),
(2,'MRT','BBA pass','30 days',550.00,'01.01.2024','02.02.2024',214),
(1,'MRT','CSE pass','30 days',500.00,'01.01.2024','02.02.2024',215),
(2,'MRT','CSE pass','30 days',500.00,'01.01.2024','02.02.2024',216);
GO
Insert into Passenger_Feedback values
(1,201,'Excellent','01.01,2024'),
(2,202,'Good','01.01,2024'),
(3,203,'Average','01.01,2024'),
(4,204,'Good','01.01,2024'),
(5,205,'Good','01.01,2024'),
(6,206,'Excellent','01.01,2024'),
(7,207,'Bad','01.01,2024'),
(8,208,'Average','01.01,2024'),
(9,209,'Average','01.01,2024'),
(10,210,'Good','01.01,2024'),
(11,211,'Good','01.01,2024'),
(12,212,'Average','01.01,2024'),
(13,213,'Good','01.01,2024'),
(14,214,'Excellent','01.01,2024'),
(15,215,'Bad','01.01,2024'),
(16,216,'Average','01.01,2024');
GO
Insert into Route values
(1,'Uttara North to Farmgate',1,11),
(2,'Uttara Center to Shahbag',2,13),
(3,'Bijoy Sarani to Motijheel',10,16),
(4,'Bangladesh Secretariat to Pallabi',15,6),
(5,'Karwan Bazar to Mirpur 10',12,6),
(6,'Dhaka University to Agargaon',14,9),
(7,'Shahbag to Kazipara',13,7),
(8,'Mirpur 11 to Uttara South',5,3),
(9,'Motijheel to Uttara North',16,1),
(10,'Farmgate tp Uttara Center',11,2);
GO
Insert into Train_Routes values
(101,1),
(102,2),
(103,3),
(104,4),
(105,5),
(106,6),
(107,7),
(108,8),
(109,9),
(110,10);
Insert into Train_Sceduler values
(1,101,1,11,'08.00','10.00'),
(2,102,2,13,'09.00','10.00'),
(3,103,10,16,'10.00','12.00'),
(4,104,15,6,'08.00','11400'),
(5,105,12,6,'08.00','09.00'),
(6,106,14,9,'09.00','10.00'),
(7,107,13,7,'09.00','10.00'),
(8,108,5,3,'08.00','10.00'),
(9,109,16,1,'09.00','12.30'),
(10,110,11,2,'10.00','11.00');
go

select*from [dbo].[Station]
select*from [dbo].[Passenger]
select*from [dbo].[Passenger_Feedback]
select*from [dbo].[Passes]
select*from [dbo].[Route]
select*from [dbo].[Passenger_Tickets]
select*from [dbo].[Tickets]
select*from [dbo].[Train]
select*from [dbo].[Train_Routes] 
select*from [dbo].[Schedule]
select*from [dbo].[Train_Sceduler]
go
--Retrieve all Train Names with capacity.
select Train_Name,
Capacity
from Train

go
--Find all station located at Mirpur Station.
select *from station 
where location='MIRPUR,DHAKA'

go
--Count the total number of ticket sold.
select count(*) as total_tickets_sold
from tickets

go
--Find scedule for a specific Train.
select * from Schedule
where Train_ID=101

go
--Retrieve all seat numbers. 
select Seat_No 
from Tickets
go
--Find total fare for specific Train_schedule.
select sum(Fare) as Total_Fare_Collection
from Tickets
where Schedule_ID=1
go
select count (*)
from Passenger_Tickets
where Ticket_ID in(
select Ticket_ID from Tickets 
where Schedule_ID=1)
go









