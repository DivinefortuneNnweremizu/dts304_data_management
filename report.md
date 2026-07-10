# Tutor-Marked Assessment

# DTS 304 - Data Management I

## Project Title

Campus Bookshop and Stationery Sales Information System

## Student Details

- **Full name:** Divinefortune Nnweremizu
- **Email:** divinefortune.nnweremizu@miva.edu.ng
- **Department:** Software Engineering
- **Matric Number:** 2024/A/SENG/0089
- **Date:** July 6, 2026

## Project Overview

This project simulates a small information management system for a campus bookshop. The system records student purchases, stores the data in a structured CSV file, creates a relational database table, applies indexes, retrieves records using SQL queries, and compares sequential search with binary search in Python.

## Step 1: Data Capture and Representation

The purchase records are stored in `bookshop_sales.csv`. The dataset contains 32 entries and the following fields:

- `customer_id`
- `customer_name`
- `purchase_date`
- `product_id`
- `product_name`
- `product_category`
- `amount`

The dataset includes different bookshop categories such as Textbooks, Stationery, Printing, Snacks, Electronics, and Departmental Items.

## Step 2: Data Indexing and Retrieval

The SQL file `bookshop_database.sql` creates a database named `campus_bookshop` and a table named `purchases`.

The required indexes were implemented as follows:

| Index Type | Column | Purpose |
| --- | --- | --- |
| Primary index | `customer_id` | Uniquely identifies each purchase record. |
| Secondary index | `product_category` | Makes category-based retrieval faster. |
| Date index | `purchase_date` | Supports date range retrieval. |

Two SQL retrieval queries were included:

- Purchases from `2026-06-10` to `2026-06-16`.
- Purchases in the `Textbooks` category.

The generated query outputs are saved in the `output` folder.

## Step 3: Search Simulation

The Python script `book_search.py` searches for product ID `BKS-705`.

The sequential search checks records one after another. The binary search first sorts the records by `product_id`, then repeatedly divides the search range until the target is found.

The search output showed:

| Search Type | Comparisons |
| --- | --- |
| Sequential search | 31 |
| Binary search | 6 |

The result shows that binary search used fewer comparisons because it searched ordered data.

## Conclusion

The project demonstrates how data can be captured, stored, indexed, retrieved, and searched in a simple campus bookshop scenario. It also shows the advantage of binary search over sequential search when data is sorted.
