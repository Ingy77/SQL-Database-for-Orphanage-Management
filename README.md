# Orphanage Management SQL Project

## Overview
This project demonstrates a simple SQL database for managing an orphanage.  
It includes tables for **orphans**, **rooms**, and **schools**, along with relationships, foreign keys, and sample queries.  

The goal of this project is to **practice database design, data insertion, and complex SQL queries** while creating a real-world scenario.

---

## Database Structure

### Tables

1. **Orphan**
   - `orphanID` (Primary Key)  
   - `FirstName`, `LastName`  
   - `Address`, `City`, `Zip_code`  
   - `Phone`, `Sex`, `Status`, `Diagnosis`  
   - `Email`, `Age`, `Room_no`, `School_no`  

2. **Room**
   - `RoomNo` (Primary Key)  
   - `Occupancy`, `Location`, `City`, `Room_capacity`  
   - `orphanID` (Foreign Key → Orphan)  

3. **School**
   - `school_id` (Primary Key)  
   - `school_name`, `school_address`, `School_teacher`  
   - `Bus_num`  

---

## Features

- Creation of tables with **primary and foreign keys**  
- Sample data insertion using `INSERT` statements  
- Basic **ALTER TABLE** operations  
- Example **queries**:
  - List orphans by room or school  
  - Count total room capacity vs. orphans  
  - Filter orphans by gender, city, or room capacity  
  - Join orphan, room, and school tables  

---

## How to Use

1. Clone or download the repository:  
   ```bash
   git clone https://github.com/your-username/orphanage-sql-project.git
