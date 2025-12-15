-- SQL statement to join dim_customers with dim_geography to enrich customer data with geographic information

SELECT
	c.CustomerID,				 -- Selects the unique identifiers for each customers
	c.CustomerName,				 -- Selects the name of each customers
	c.Email,					 -- Selects the email of each customers
	c.Gender,					 -- Selects the gender of each customers
	c.Age,						 -- Selects the age of each customers		
	g.Country,					 -- Selects the country from the geography table to enrich customer data
	g.City						 -- Selects the city from the geography table to enrich customer data
FROM 
	[dbo].[customers] AS c		 -- Specifies the alias 'c' for the dim_customers table
LEFT JOIN [dbo].[geography] g    -- Specifies the alias 'g' for the dim_geography table
ON c.GeographyID = g.GeographyID -- -- Joins the two tables on the GeographyID field to match customers with their geographic information