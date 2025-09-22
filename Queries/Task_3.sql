SELECT
    product_type,
    MIN(price) AS min_price,
    MAX(price) AS max_price
FROM
	public.products
GROUP BY
	product_type;