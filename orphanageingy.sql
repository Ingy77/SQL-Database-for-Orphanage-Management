create database Orphanageingy

CREATE TABLE orphan(
    orphanID int not null  PRIMARY KEY ,
	FirstName varchar(255) not null,
    LastName varchar(255),
    Address varchar(255),
    City varchar(255),
	Zip_code varchar(5),
	phone  varchar(11),
	sex varchar(255) ,
	staus varchar(255) ,
	dignouses varchar(255) 
);



create table School
(
school_id  int ,
schoo_name varchar(255) not Null,
school_address varchar(255) ,
Scool_teacher varchar(255) not Null,
Bus_num   int ,
constraint pk
 primary key (school_id)
 )
 CREATE TABLE ROOM(
    RoomNo int not null PRIMARY KEY,
	Occupancy varchar(2),
    Location varchar(255),
    City varchar(255),
	Room_capcity  int not null ,
	Avaliable_from date ,
	Avaliable_to  date ,
	orphanID int not null ,
    FOREIGN KEY (orphanID) REFERENCES orphan (orphanID)
);

ALTER TABLE orphan
	ADD Email varchar(255);

ALTER TABLE orphan
	ADD Age int;


alter table room 
   Add Ocupation_Now int ;

alter table room 
drop Avaliable_to ,Avaliable_from ;



INSERT INTO ROOM
           (RoomNo,Location, City  , Room_capcity ,orphanID)
     VALUES
           (4 ,'zaki rostom Naser City ' , 'cairo'  , 10 , 2) ;


INSERT INTO ROOM
           (RoomNo,Location, City  , Room_capcity ,orphanID)
     VALUES
           (4 ,'zaki rostom Naser City ' , 'cairo'  , 10 ,3 ) ;

		   iNSERT INTO orphan
           (orphanID,FirstName,LastName ,City ,phone,sex,staus,dignouses)
     VALUES
           (4,'Hany','Ahmed','unkown' ,010161431775,'Male', 'child', 'deabatce') ;



INSERT INTO ROOM
           (RoomNo,Room_capcity,orphanID)
     VALUES
           (1,5,4) ;



INSERT INTO ROOM
           (RoomNo,Room_capcity,orphanID)
     VALUES
           (2,10,2) ;


INSERT INTO ROOM
           (RoomNo,Room_capcity,orphanID)
     VALUES
           (3,9,1) ;
		   INSERT INTO ROOM
           (RoomNo,Occupancy, Room_capcity,Location, City  , orphanID)
     VALUES
           (3,9,1) ;


alter table room 
DROP COLUMN Avaliable_to ,Avaliable_from ;

ALTER TABLE orphan
	ADD Room_no int;

	ALTER TABLE orphan
	ADD school_no  int;





insert into School values(111,'Nozha School','Nozha','Noha',1254);
			insert into School values(222,'Farouk School','Abbsia','Ahmed',1256);
			insert into School values(333,'El Minar School','Nasr City','Ali',2458);
			insert into School values(444,'Modern School','Dokki','Omar',1284);
			insert into School values(555,'Future School','Giza','Remm',3254);

			 select * from ROOM;
	   select * from orphan ;
	 
	 



	    SELECT SUM(Room_capcity) AS 'Total CAPICITY OF ROOMS' , count(orphanID) As 'Total Orphane id = 2'
		FROM ROOM
		where orphanID = 2  ;


	

		SELECT FirstName, LastName ,address , orphan.City , sex ,dignouses
		FROM orphan JOIN ROOM ON orphan.orphanID = ROOM.orphanID 
		where ROOM.orphanID = 4  or  ROOM.orphanID = 2 ;
		
				SELECT FirstName, LastName ,orphan.City 
		FROM orphan JOIN ROOM 
		ON orphan.orphanID = ROOM.orphanID 
		where Room_capcity = 10;

		
		SELECT FirstName, LastName ,sex , RoomNo , orphan.orphanID
		FROM orphan JOIN ROOM 
		ON orphan.orphanID = ROOM.orphanID 
		where sex='Male';





		select FirstName,LastName
		from Orphan
			where orphanID
	      	in ( select orphanID from Orphan where sex='Female');

			
			
			SELECT Room.RoomNo, Room.Room_capcity, School.schoo_name,  School.school_address, School.Shcool_teacher
			FROM  Orphan INNER JOIN
                         Room ON Orphan.Room_no = Room.RoomNo INNER JOIN
                         School ON Orphan.school_no = School.school_id;



