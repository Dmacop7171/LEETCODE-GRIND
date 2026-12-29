-- Write your PostgreSQL query statement below
-- Write a solution to find the average selling price for each product. 
-- average_price should be rounded to 2 decimal places. If a product does not have any 
-- sold units, its average selling price is assumed to be 0.
select p.product_id , coalesce(round(1.0 * sum(p.price * u.units) / nullif(sum(u.units),0) , 2 ),0) as average_price
from Prices as p left join UnitsSold as u on p.product_id = u.product_id
and u.purchase_date >= p.start_date and u.purchase_date <= p.end_date
group by p.product_id

