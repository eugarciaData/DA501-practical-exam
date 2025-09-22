# Dataset Description - FoodYum Products

The dataset contains product information for FoodYum, a U.S.-based grocery chain.  
It includes the following columns:

| Column Name        | Criteria                                                                                                                      |
|--------------------|-------------------------------------------------------------------------------------------------------------------------------|
| product_id         | Nominal. The unique identifier of the product. Missing values are not possible due to the database structure.                 |
| product_type       | Nominal. The product category type of the product, one of 5 values (Produce, Meat, Dairy, Bakery, Snacks). Missing values → "Unknown". |
| brand              | Nominal. The brand of the product. One of 7 possible values. Missing values → "Unknown".                                      |
| weight             | Continuous. Weight of the product in grams. Any positive value, rounded to 2 decimals. Missing values → overall median weight.|
| price              | Continuous. Price in US dollars. Any positive value, rounded to 2 decimals. Missing values → overall median price.            |
| average_units_sold | Discrete. Average number of units sold each month (positive integer). Missing values → 0.                                     |
| year_added         | Nominal. Year when the product was first added to stock. Missing values → 2022.                                               |
| stock_location     | Nominal. Stock warehouse location (A, B, C, or D). Missing values → "Unknown".                                                |

## Data Quality Notes
- **year_added**: some missing values due to a 2022 system bug → replaced with `2022`.  
- **brand**: inconsistent placeholders (`-`, `_`) are replaced with `"Unknown"`.  
- **weight**: required numeric parsing (removing non-numeric characters).  
- **price**: filled with overall median where missing.  
- **stock_location**: standardized to uppercase; missing values replaced with `"Unknown"`.  