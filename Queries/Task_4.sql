SELECT
	product_id,
	price,
	average_units_sold
FROM
	public.products
WHERE
	product_type IN ('Meat', 'Dairy')
	AND average_units_sold > 10;