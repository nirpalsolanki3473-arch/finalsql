# 🎟️ Event Management & Ticket Sales Analysis (MySQL)

## 📌 Project Overview

The **Event Management & Ticket Sales Analysis** project is a SQL-based data analytics project designed to analyze event bookings, ticket sales, attendee behavior, payment transactions, and event performance.

The project uses a relational database built in MySQL to simulate a real-world event management business.

The main objective is to transform raw event and transaction data into meaningful business insights that can help event organizers make better decisions regarding ticket pricing, event planning, revenue management, and customer engagement.

## 🎯 Business Problem

Event management businesses handle large amounts of information related to events, venues, organizers, attendees, ticket bookings, and payments.

Without proper analysis, businesses may struggle to:

- Identify their highest-revenue events.
- Monitor ticket booking performance.
- Identify events with high or low demand.
- Track pending and refunded payments.
- Understand attendee booking patterns.
- Compare organizer performance.
- Identify events with unused seating capacity.

This project uses SQL queries to solve these business problems and generate useful insights.

## 🛠️ Tech Stack

- **Database:** MySQL
- **SQL Environment:** MySQL Workbench
- **Language:** SQL
- **Data Analysis:** MySQL queries
- **Data Modeling:** Relational Database Design

## 🗄️ Database Structure

The project contains six relational tables.

| Table | Description |
|---|---|
| venues | Stores venue information and capacity |
| organizer | Stores organizer details |
| events | Stores event information, dates, prices and available seats |
| attendees | Stores attendee information |
| tickets | Stores event ticket bookings and booking status |
| payments | Stores payment amounts, dates and payment status |

### Database Relationships

- One venue can host multiple events.
- One organizer can manage multiple events.
- One attendee can book tickets for multiple events.
- One event can have multiple ticket bookings.
- Each ticket can have an associated payment record.

**Primary Keys and Foreign Keys** are used to establish relationships and maintain referential integrity.

A UNIQUE constraint on `(attendeeid, eventid)` prevents an attendee from booking the same event more than once.

## 📊 Dataset Information

The project uses synthetic sample data created through SQL INSERT statements.

| Entity | Records |
|---|---:|
| Venues | 17 |
| Organizers | 16 |
| Events | 30 |
| Attendees | 40 |
| Tickets | 55 |
| Payments | 55 |

The dataset includes:

- Different event categories such as music, technology, sports, business, food and entertainment.
- Multiple venues across Indian cities.
- Different ticket prices and seating capacities.
- Booked, Pending and Cancelled ticket statuses.
- Paid, Pending and Refunded payment statuses.

**Note:** This is a simulated dataset created for analytical and educational purposes, not a real business transaction dataset.

## 🔍 SQL Concepts Implemented

This project demonstrates practical implementation of the following SQL concepts:

### 1. Database Creation and Management
- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- UPDATE
- DELETE
- ALTER TABLE
- DROP / MODIFY operations

### 2. Data Retrieval and Filtering
- SELECT
- WHERE
- DISTINCT
- ORDER BY
- LIMIT
- BETWEEN
- AND / OR
- IN
- Comparison operators

### 3. Aggregate Functions
- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()

### 4. Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- Multiple-table joins
- Self-contained multi-table analysis

### 5. Grouping and Filtering
- GROUP BY
- HAVING
- Aggregate-based filtering

### 6. Subqueries
- Nested subqueries
- Multiple-level subqueries
- IN and EXISTS-related concepts
- Derived tables
- Aggregate comparisons using subqueries

### 7. Window Functions
- RANK()
- OVER()
- ORDER BY inside window functions
- Cumulative calculations using window aggregates

### 8. Conditional Logic
- CASE WHEN
- Business categorization
- Payment status classification

### 9. Date and String Functions
- DATEDIFF()
- DATE_FORMAT()
- MONTH()
- CURRENT_DATE()
- UPPER()
- TRIM()
- COALESCE()

### 10. Database Constraints
- PRIMARY KEY
- FOREIGN KEY
- UNIQUE
- ON DELETE SET NULL

## 💼 Business Analysis Performed

The project includes SQL queries designed to investigate the following business questions:

| Business Question | SQL Approach |
|---|---|
| Which events generate the highest ticket sales value? | JOIN, SUM, GROUP BY, ORDER BY |
| Which events have the highest revenue? | Multi-table JOIN and aggregation |
| Which attendees booked tickets recently? | Date functions and filtering |
| Which events have higher remaining seat availability? | WHERE and conditional filtering |
| Which attendees have pending payments? | LEFT JOIN and WHERE |
| Which events have the highest attendee count? | COUNT and GROUP BY |
| Which events generate revenue above average? | Subqueries and aggregate functions |
| Which organizers manage more than three events? | GROUP BY and HAVING |
| Which event has the highest number of attendees? | Nested subqueries and aggregation |
| How does event revenue rank against other events? | RANK() window function |
| How can events be categorized by ticket demand? | CASE WHEN |
| How can payment statuses be classified? | CASE WHEN |

## 📈 Key Analytical Areas

### Revenue Analysis
Analyzes payment transactions to identify revenue generated by events and compare event performance.

### Booking Analysis
Examines ticket booking records to understand booking activity, cancellations, and attendee behavior.

### Event Demand Analysis
Uses remaining seats and total capacity to classify events into high, moderate, and low-demand categories.

### Payment Analysis
Evaluates paid, pending, and refunded transactions to understand payment performance.

### Organizer Performance
Compares organizers based on the number of events they manage.

### Attendee Analysis
Identifies attendee booking patterns, multiple event participation, and payment-related information.

## ⚙️ How to Run This Project

1. Install MySQL Server and MySQL Workbench.
2. Clone or download this GitHub repository.
3. Open MySQL Workbench.
4. Create the database using:

```sql
CREATE DATABASE prf;
USE prf;
```

5. Execute the CREATE TABLE statements in the correct dependency order:
   - venues
   - organizer
   - attendees
   - events
   - tickets
   - payments

6. Execute the INSERT statements to populate the tables.
7. Run the analytical SQL queries.
8. Review the results to understand event performance, ticket bookings, and payment trends.

```

## 🚀 Project Outcome

This project demonstrates how SQL can be used to build a relational database, manage structured business information, and perform practical business analysis.

It showcases the ability to:

- Design relational database schemas.
- Establish relationships between multiple tables.
- Write complex SQL queries.
- Analyze business performance using aggregate functions.
- Apply joins and subqueries to solve business questions.
- Use window functions for analytical calculations.
- Convert raw transactional data into meaningful insights.

## 🔮 Future Improvements

- Build an interactive Power BI dashboard for event performance.
- Use Python for exploratory data analysis and visualization.
- Add more realistic transactional data.
- Perform monthly and quarterly revenue analysis.
- Develop automated reporting for event organizers.
- Analyze customer retention and booking trends.

## 👨‍💻 Author

**Nirpalsinh Solanki**

Aspiring Data Analyst | SQL | Data Analytics

GitHub: [nirpalsolanki3473-arch](https://github.com/nirpalsolanki3473-arch)

---

⭐ If you find this project useful, feel free to explore the repository and connect with me.
