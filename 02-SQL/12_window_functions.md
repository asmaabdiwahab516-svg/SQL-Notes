# Lesson 9: Window Functions in SQL

## 1. Introduction to Window Functions

In data analysis, there are situations where we need to calculate values across multiple records without losing the individual rows in the original result.

For example, a retail business may want to:

- Calculate the total sales made by each customer while still displaying individual orders.
- Rank products according to their prices.
- Compare each month's sales with the previous month.
- Calculate a running total of sales over time.
- Identify the highest-value order for each customer.

These tasks require calculations across multiple rows of data.

SQL provides **window functions** to perform these calculations.

A window function performs a calculation across a set of related rows, called a *window*, while retaining the individual rows in the query result.

This is different from aggregate functions used with `GROUP BY`.

### GROUP BY vs Window Functions

Consider a table containing customer orders.

When we use `GROUP BY`, SQL combines records into groups and returns one result per group.

When we use a window function, SQL calculates values across related records but keeps the individual records in the result.

For example:

**Using GROUP BY:**

```sql
SELECT
    CustomerID,
    COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY CustomerID;
```

This returns one row per customer.

**Using a window function:**

```sql
SELECT
    OrderID,
    CustomerID,
    OrderDate,
    COUNT(OrderID) OVER (
        PARTITION BY CustomerID
    ) AS TotalOrders
FROM Orders;
```

This returns individual orders while displaying the total number of orders placed by each customer on every corresponding row.

The difference is that `GROUP BY` reduces the number of rows, whereas a window function preserves the individual records.

## 2. Understanding the OVER() Clause

Window functions use the `OVER()` clause to define the set of rows over which a calculation should be performed.

Basic syntax:

```sql
function_name() OVER (
    PARTITION BY column_name
    ORDER BY column_name
)
```

The `OVER()` clause can contain two important components:

**PARTITION BY**

Divides the result set into smaller groups, called partitions.

Each partition is processed independently.

For example:

```sql
PARTITION BY CustomerID
```

This means that calculations will be performed separately for each customer.

Unlike `GROUP BY`, partitioning does not combine the rows into one record per group.

**ORDER BY**

Defines the order in which rows should be considered within a window.

For example:

```sql
ORDER BY OrderDate
```

This arranges the records chronologically within each partition.

`PARTITION BY` and `ORDER BY` are optional depending on the window function and the calculation being performed.

## 3. Aggregate Window Functions

Aggregate functions such as `SUM()`, `AVG()`, `COUNT()`, `MIN()`, and `MAX()` can be used as window functions.

This allows us to calculate aggregate values without grouping the records into a single row.

### Example 1: Total orders per customer

A retail business wants to see every order alongside the total number of orders placed by that customer.

```sql
SELECT
    OrderID,
    CustomerID,
    OrderDate,
    COUNT(OrderID) OVER (
        PARTITION BY CustomerID
    ) AS TotalOrders
FROM Orders;
```

The `COUNT()` function calculates the number of orders in each customer's partition.

Every order remains visible, and the customer's total order count is repeated across their records.

### Example 2: Total spending per customer

Suppose a business wants to calculate the total spending per customer while retaining individual order details.

```sql
SELECT
    o.OrderID,
    o.CustomerID,
    od.ProductID,
    od.Quantity,
    p.Price,
    od.Quantity * p.Price AS OrderValue,
    SUM(od.Quantity * p.Price) OVER (
        PARTITION BY o.CustomerID
    ) AS CustomerTotalSpending
FROM Orders o
INNER JOIN OrderDetails od
    ON o.OrderID = od.OrderID
INNER JOIN Products p
    ON od.ProductID = p.ProductID;
```

The query calculates the value of each order detail and then calculates the total spending across all records belonging to the same customer.

The result retains the individual order-detail records.



