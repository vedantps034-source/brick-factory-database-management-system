
# Brick Factory Database Management System

A MySQL-based Database Management System designed for a large-scale brick manufacturing factory. This project was developed as part of the Database course at **SP Jain School of Global Management**.

## Project Overview

The project focuses on designing and implementing a relational database that manages the major operations of a brick manufacturing business, including raw material procurement, family-based production, kiln operations, customer orders, and product dispatches.

The database aims to improve data organization, maintain accuracy, reduce redundancy, and support business decision-making through SQL queries.

## Objectives

- Design a relational database for brick factory operations.
- Create an Entity Relationship Diagram (ERD).
- Implement database normalization up to Third Normal Form (3NF).
- Build and manage the database using MySQL.
- Apply primary keys, foreign keys, and integrity constraints.
- Perform business analysis using SQL queries.
- Demonstrate transaction management and ACID properties.

## Database Structure

The database consists of 10 tables:

| Table | Purpose |
|---|---|
| Suppliers | Stores supplier information |
| Raw_Material | Stores raw material details |
| Purchases | Records raw material purchases |
| Families | Stores brick-making family details |
| Manufacturing_Seasons | Stores manufacturing season information |
| Daily_Production | Records daily brick production |
| Kiln_Rounds | Tracks kiln loading and coal consumption |
| Customers | Stores customer information |
| Orders | Records customer orders and payments |
| Dispatches | Tracks order dispatches and delivery details |

## Entity Relationship Diagram

The ER diagram illustrates the relationships between the database entities, including primary keys, foreign keys, and cardinalities.

![Brick Factory ER Diagram](ER_Diagram.png)

## Key Business Questions

The database is designed to answer the following 10 business questions:

1. Which suppliers have supplied the highest quantity of raw materials, and how much has the factory spent purchasing from each supplier?
2. Which raw materials have the highest rejection quantities, and how much money has been refunded by suppliers?
3. Which brick-making families have produced the highest number of bricks during each manufacturing season?
4. What is the total number of bricks produced by the factory across all manufacturing seasons?
5. How much has the factory spent on raw material purchases, and how much has it received in supplier refunds?
6. Which families have produced more than 20,000 bricks during a manufacturing season?
7. Which manufacturing seasons have achieved production of more than 100,000 bricks?
8. Which kiln rounds consumed more coal than the average coal consumption per round?
9. Which customers have placed the highest-value orders, and what is their total order value?
10. Which orders have outstanding balances, and how much money is still due from each customer?

## SQL Implementation

The project uses **MySQL** for database creation, data management, and business analysis.

The SQL implementation covers:

- Database and table creation
- Primary key and foreign key constraints
- Data insertion and modification
- Data validation using constraints
- Filtering and sorting
- Aggregate functions
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Subqueries
- Transaction management

## Normalization

The database design follows the normalization process up to **Third Normal Form (3NF)**.

The normalization section explains:

- Unnormalized Form (UNF)
- First Normal Form (1NF)
- Second Normal Form (2NF)
- Third Normal Form (3NF)
- Functional dependencies
- Reduction of data redundancy and anomalies

## Transaction Management and ACID Properties

The project demonstrates database transaction management through:

- Atomicity
- Consistency
- Isolation
- Durability

Transactions are implemented using MySQL commands such as `START TRANSACTION`, `COMMIT`, and `ROLLBACK`.

## Technology Stack

- **Database:** MySQL
- **Database Hosting:** Amazon Web Services (AWS RDS)
- **Database Client:** MySQL Workbench
- **Diagram Design:** Lucidchart

## Repository Contents

| File | Description |
|---|---|
| `BrickFactoryDB.sql` | SQL database implementation and sample data |
| `ER_Diagram.png` | Entity Relationship Diagram |
| `Final DB Project Report.pdf` | Complete project documentation |
| `README.md` | Project overview and documentation |

## Academic Information

**Student:** Vedant Bavishi  
**Course:** DSP (Database)  
**College:** SP Jain School of Global Management  
**Faculty:** JP Sir  

---

*Developed as an academic database management project based on a real-world brick manufacturing business.*
