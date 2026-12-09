# Functions in SQL

## 1. Introduction to SQL Functions

SQL functions are built-in operations that perform specific tasks on data and return a result.

They help us manipulate, calculate, transform, and analyze data stored in database tables.

For example, SQL functions can be used to:
- Calculate the total number of records in a table.
- Find the average price of products.
- Convert text to uppercase or lowercase.
- Extract parts of a date.
- Perform mathematical calculations.
- Combine values from different columns.

### Types of SQL Functions

SQL functions are broadly categorized into two main groups:

1. **Aggregate Functions**
2. **Scalar Functions**

---

## 2. Aggregate Functions

Aggregate functions perform calculations on a collection of rows and return a single result.

They are commonly used when summarizing data.

The most commonly used aggregate functions include:

| Function | Description |
|---|---|
| `COUNT()` | Counts the number of records. |
| `SUM()` | Calculates the total of numeric values. |
| `AVG()` | Calculates the average of numeric values. |
| `MIN()` | Returns the smallest value. |
| `MAX()` | Returns the largest value. |

### 2.1 COUNT()

The `COUNT()` function returns the number of records or non-NULL values in a column.

**Example 1: Count all customers**

```sql
SELECT COUNT(*) AS TotalCustomers
FROM Customers;
```

This counts all records in the Customers table.

**Example 2: Count customers with email addresses**

```sql
SELECT COUNT(Email) AS CustomersWithEmail
FROM Customers;
```

This counts only customers whose Email column is not NULL.

### 2.2 SUM()

The `SUM()` function calculates the total of numeric values in a column.

**Example: Calculate the total quantity of products ordered.**

```sql
SELECT SUM(Quantity) AS TotalQuantity
FROM OrderDetails;
```

### 2.3 AVG()

The `AVG()` function calculates the average of numeric values in a column.

**Example: Calculate the average product price.**

```sql
SELECT AVG(Price) AS AveragePrice
FROM Products;
```

### 2.4 MIN()

The `MIN()` function returns the smallest value in a column.

**Example: Find the cheapest product price.**

```sql
SELECT MIN(Price) AS CheapestPrice
FROM Products;
```

### 2.5 MAX()

The `MAX()` function returns the largest value in a column.

**Example: Find the most expensive product price.**

```sql
SELECT MAX(Price) AS HighestPrice
FROM Products;
```

### Using Aggregate Functions with GROUP BY

Aggregate functions can be combined with `GROUP BY` to perform calculations for different categories or groups.

**Example: Calculate the total sales for each customer.**

```sql
SELECT
    CustomerID,
    SUM(TotalAmount) AS TotalSpent
FROM Orders
GROUP BY CustomerID;
```

This calculates the total amount spent by each customer.

**Example: Find the average product price in each category.**

```sql
SELECT
    CategoryID,
    AVG(Price) AS AveragePrice
FROM Products
GROUP BY CategoryID;
```

### Using Aggregate Functions Without GROUP BY

Aggregate functions can also be used without `GROUP BY`.

When used without grouping, the function calculates a result across all the qualifying rows.

```sql
SELECT AVG(Price) AS AveragePrice
FROM Products;
```

This returns one average price for the entire Products table.

---

## 3. Scalar Functions

Scalar functions operate on individual values and return a single result for each row.

Unlike aggregate functions, which summarize multiple rows, scalar functions can transform or manipulate individual values.

Scalar functions can be categorized into several groups.

### 3.1 String Functions

String functions are used to manipulate text values.

Common string functions include:

| Function | Description |
|---|---|
| `UPPER()` | Converts text to uppercase. |
| `LOWER()` | Converts text to lowercase. |
| `LENGTH()` | Returns the length of a string in bytes. |
| `CONCAT()` | Combines two or more strings. |
| `TRIM()` | Removes leading and trailing spaces. |
| `SUBSTRING()` | Extracts part of a string. |
| `REPLACE()` | Replaces part of a string with another value. |

**Example 1: UPPER()**

Convert customer first names to uppercase.

```sql
SELECT
    UPPER(FirstName) AS UppercaseName
FROM Customers;
```

**Example 2: LOWER()**

Convert customer email addresses to lowercase.

```sql
SELECT
    LOWER(Email) AS LowercaseEmail
FROM Customers;
```

**Example 3: CONCAT()**

Combine customers' first and last names.

```sql
SELECT
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;
```

**Example 4: LENGTH()**

Find the number of bytes in each customer's first name.

```sql
SELECT
    FirstName,
    LENGTH(FirstName) AS NameLength
FROM Customers;
```

**Example 5: TRIM()**

Remove leading and trailing spaces from customer names.

```sql
SELECT
    TRIM(FirstName) AS CleanFirstName
FROM Customers;
```

**Example 6: SUBSTRING()**

Extract the first three characters of each customer's first name.

```sql
SELECT
    FirstName,
    SUBSTRING(FirstName, 1, 3) AS ShortName
FROM Customers;
```

The syntax is:

```sql
SUBSTRING(string, start_position, length)
```

**Example 7: REPLACE()**

Replace a particular text value with another.

```sql
SELECT
    REPLACE(Email, 'gmail.com', 'outlook.com') AS UpdatedEmail
FROM Customers;
```

This replaces occurrences of `gmail.com` with `outlook.com` in the returned results. It does not permanently update the table.

---

### 3.2 Numeric Functions

Numeric functions perform mathematical operations on numeric values.

Common numeric functions include:

| Function | Description |
|---|---|
| `ROUND()` | Rounds a number to a specified number of decimal places. |
| `CEIL()` | Returns the smallest integer greater than or equal to a number. |
| `FLOOR()` | Returns the largest integer less than or equal to a number. |
| `ABS()` | Returns the absolute value of a number. |
| `MOD()` | Returns the remainder after division. |

**Example 1: ROUND()**

Round product prices to two decimal places.

```sql
SELECT
    ProductName,
    ROUND(Price, 2) AS RoundedPrice
FROM Products;
```

**Example 2: CEIL()**

Round a product price upwards to the nearest integer.

```sql
SELECT
    Price,
    CEIL(Price) AS RoundedPrice
FROM Products;
```

**Example 3: FLOOR()**

Round a product price downwards to the nearest integer.

```sql
SELECT
    Price,
    FLOOR(Price) AS RoundedPrice
FROM Products;
```

**Example 4: ABS()**

Return the absolute value of a number.

```sql
SELECT ABS(-250) AS AbsoluteValue;
```

**Example 5: MOD()**

Find the remainder when a number is divided by another number.

```sql
SELECT MOD(17, 5) AS Remainder;
```

---

### 3.3 Date and Time Functions

Date and time functions help us work with dates and timestamps.

Common date and time functions include:

| Function | Description |
|---|---|
| `NOW()` | Returns the current date and time. |
| `CURDATE()` | Returns the current date. |
| `CURTIME()` | Returns the current time. |
| `YEAR()` | Extracts the year from a date. |
| `MONTH()` | Extracts the month from a date. |
| `DAY()` | Extracts the day of the month from a date. |
| `DATEDIFF()` | Calculates the difference between two dates in days. |
| `DATE_FORMAT()` | Formats a date into a specified format. |

**Example 1: NOW()**

Retrieve the current date and time.

```sql
SELECT NOW() AS CurrentDateTime;
```

**Example 2: CURDATE()**

Retrieve the current date.

```sql
SELECT CURDATE() AS CurrentDate;
```

**Example 3: YEAR()**

Extract the year from each order date.

```sql
SELECT
    OrderID,
    OrderDate,
    YEAR(OrderDate) AS OrderYear
FROM Orders;
```

**Example 4: MONTH()**

Extract the month from each order date.

```sql
SELECT
    OrderID,
    MONTH(OrderDate) AS OrderMonth
FROM Orders;
```

**Example 5: DATEDIFF()**

Calculate the number of days between an order date and a delivery date.

```sql
SELECT
    OrderID,
    DATEDIFF(DeliveryDate, OrderDate) AS DeliveryDays
FROM Orders;
```

**Example 6: DATE_FORMAT()**

Display order dates in a more readable format.

```sql
SELECT
    OrderID,
    DATE_FORMAT(OrderDate, '%d-%m-%Y') AS FormattedDate
FROM Orders;
```

---

### 3.4 NULL Functions

NULL functions help us handle missing or NULL values in database records.

Common functions include:

| Function | Description |
|---|---|
| `IFNULL()` | Returns an alternative value if the expression is NULL. |
| `COALESCE()` | Returns the first non-NULL value from a list of expressions. |

**Example 1: IFNULL()**

Suppose some customers do not have phone numbers recorded.

```sql
SELECT
    FirstName,
    IFNULL(Phone, 'Not Provided') AS PhoneNumber
FROM Customers;
```

If the Phone column contains NULL, the query displays 'Not Provided' instead.

**Example 2: COALESCE()**

Return the first available contact detail.

```sql
SELECT
    FirstName,
    COALESCE(Phone, Email, 'No Contact Available') AS Contact
FROM Customers;
```

This checks the values in the following order:
1. Phone
2. Email
3. 'No Contact Available'

It returns the first value that is not NULL.

---

## 4. Combining SQL Functions

SQL functions can be combined within the same query to perform more complex operations.

**Example 1: Combine first and last names and convert them to uppercase.**

```sql
SELECT
    UPPER(CONCAT(FirstName, ' ', LastName)) AS FullName
FROM Customers;
```

**Example 2: Calculate total revenue from order details.**

Suppose the OrderDetails table contains Quantity and UnitPrice.

```sql
SELECT
    SUM(Quantity * UnitPrice) AS TotalRevenue
FROM OrderDetails;
```

Here:
- `Quantity * UnitPrice` calculates the revenue for each order detail.
- `SUM()` adds the individual amounts to calculate total revenue.

**Example 3: Calculate total sales for each year.**

```sql
SELECT
    YEAR(OrderDate) AS OrderYear,
    SUM(TotalAmount) AS AnnualSales
FROM Orders
GROUP BY YEAR(OrderDate);
```

This extracts the year from each order date and calculates total sales for each year.

---

## 5. Aggregate Functions vs Scalar Functions

| Aggregate Functions | Scalar Functions |
|---|---|
| Operate on a collection of rows. | Operate on individual values. |
| Return one result per group. | Return one result for each row processed. |
| Commonly used for summarizing data. | Commonly used for manipulating data. |
| Examples: `SUM()`, `AVG()`, `COUNT()`. | Examples: `UPPER()`, `ROUND()`, `YEAR()`. |

---

## 6. Important Considerations

1. Aggregate functions generally ignore NULL values, except `COUNT(*)`, which counts rows regardless of NULL values.
2. Scalar functions can be used in `SELECT`, `WHERE`, and `ORDER BY` clauses, among other places.
3. Aggregate functions can be used with `GROUP BY` to summarize records by category.
4. Functions can be nested inside other functions.
5. The exact functions and syntax available may vary between database management systems. The examples in these notes use MySQL.

---

## 7. Practice Exercises

Using the Customers, Products, Orders, and OrderDetails tables, attempt the following exercises.

### Exercise 1: Aggregate Functions

1. Count the total number of customers.
2. Find the total number of products.
3. Calculate the average product price.
4. Find the cheapest and most expensive products.
5. Calculate the total quantity of products ordered.
6. Calculate the total amount spent by all customers.

### Exercise 2: String Functions

1. Retrieve all customer first names in uppercase.
2. Retrieve all customer last names in lowercase.
3. Combine the first and last names into a FullName column.
4. Extract the first three characters of each product name.
5. Find the length of each product name.

### Exercise 3: Numeric Functions

1. Round all product prices to two decimal places.
2. Round product prices upwards to the nearest integer.
3. Round product prices downwards to the nearest integer.
4. Calculate the absolute value of -150.

### Exercise 4: Date Functions

1. Retrieve the current date and time.
2. Extract the year from each order date.
3. Extract the month from each order date.
4. Calculate the number of days between the order date and delivery date.
5. Display order dates in the format DD-MM-YYYY.

### Exercise 5: Combining Functions

1. Retrieve customer full names in uppercase.
2. Calculate the total sales for each year.
3. Calculate the average product price for each category.
4. Calculate the total amount spent by each customer.
5. Display customer phone numbers, replacing NULL values with 'Not Provided'.

---

## 8. Summary

SQL functions make it easier to manipulate, calculate, and analyze data directly within a database.

The two main categories are:

- **Aggregate Functions:** Used to summarize data across multiple rows.
- **Scalar Functions:** Used to manipulate individual values and return results for each row.

Understanding how to use these functions is essential when writing SQL queries for data analysis and reporting.