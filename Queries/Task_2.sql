SELECT
    product_id,
	
    COALESCE(product_type, 'Unknown') AS product_type,
	
    COALESCE(
        CASE 
            WHEN brand = '-' THEN 'Unknown'
            WHEN brand = '_' THEN 'Unknown'
            ELSE brand
        END,
        'Unknown'
    ) AS brand,
	
    ROUND(
    	COALESCE(
        	NULLIF(REGEXP_REPLACE(weight, '[^0-9.]', '', 'g'), '')::NUMERIC,
        	(SELECT PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY REGEXP_REPLACE(weight, '[^0-9.]', '', 'g')::NUMERIC)
        	FROM products
         	WHERE weight IS NOT NULL AND weight <> '')
    	)::NUMERIC,
    	2
) AS weight,
	
    ROUND(
    	COALESCE(
        	price::NUMERIC,
        	(SELECT PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price)
         	FROM products
         	WHERE price IS NOT NULL)
    	)::NUMERIC,
    	2
) AS price,
	
    COALESCE(average_units_sold, 0) AS average_units_sold,
    
    COALESCE(year_added, 2022) AS year_added,
    
    COALESCE(UPPER(NULLIF(stock_location, '')), 'Unknown') AS stock_location

FROM
	public.products;