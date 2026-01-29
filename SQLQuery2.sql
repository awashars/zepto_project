use company
select * from Zepto

select * from Zepto
where mrp = 0 or discountedsellingprice = 0

Delete from Zepto
where mrp = 0

--convert paise into rupees
update Zepto 
set mrp = mrp/100.00,
discountedsellingprice = discountedsellingprice/100.00

select mrp,discountedsellingprice from Zepto

--Analyze bussiness problems.

--Q1:-what is the highest discount percentage

select Distinct(name),mrp,discountpercent
from Zepto
order by discountpercent desc

--Q2:-what are the product with High MRP but out of stock

select Distinct(name),mrp
from Zepto
where outofstock = 1 and mrp > 300
order by mrp desc;

--Q3:- calculate the Estimated Revanue foe each catagory

select category ,
sum(discountedsellingprice * availablequantity) as Total_Revenue
from Zepto
group by category
order by Total_Revenue

--Q4:-Find all products where MRP is greater than 500 and discount is less than 10%

select Distinct(name),mrp, discountpercent
from Zepto
where mrp > 500 and discountpercent < 10
order by mrp desc, discountpercent desc

--Q5:- Identify the top 5 category offering the highest avarege discount petcentage

select Top 5 category ,
Round(AVG(discountpercent),2) as avg_discount
from Zepto
group by category 
order by avg_discount desc 

--Q6:- Find the price per gram for product above 100g abd sort by best value

select Distinct(name), weightingms ,discountedsellingprice,
Round(discountedsellingprice/weightingms,2) As price_per_gram
from Zepto
where weightingms > 100
order by price_per_gram

--Q7:- Group the product into catagoies like low Medium ,Bulk

select Distinct(name),weightingms,
case when weightingms < 1000 Then 'Low'
     when weightingms < 5000 Then 'Medium'
     Else 'Bulk'
     End as weight_catagory
from Zepto

--Q8:- what is total Inventory weight per category.

select category,
sum(weightingms * availablequantity) as total_weight
from Zepto
group by category
order by total_weight