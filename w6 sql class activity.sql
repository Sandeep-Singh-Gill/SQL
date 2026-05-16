-- --Task 2
-- USE classicmodels;
-- Write a SQL query to display the total number of products ordered for each customer on each order date. Retrieve the customerNumber, 
-- orderDate, and the total quantity of products ordered (as total_products). Remember you need to group by. 
-- Also, order the results by orderDate and customerNumber. Limit the output to the top 10 records. 
-- Check the diagram of classicmodels schema to see which tables you need to work on and join on, etc. 

use classicmodels;
select o.customerNumber, o.orderDate, sum(d.quantityOrdered)  as total_products from 
  orders as o join orderDetails as d  on o.orderNumber = d.orderNumber group by o.orderDate, o.customerNumber limit 10 ;

-- USE world;
-- Write an SQL query to display the total population for each continent, along with the total land surface area. 
-- Only include continents where the total population is at least 500 million. 
-- Retrieve the continent, the sum of population as total_population, and the sum of SurfaceArea as total_land_area. 
-- Limit the output to the top 10 records.
-- Open the ERD diagram and use it. Do you need join for this exercise?

use world;
select Continent,sum(Population) as total_population, sum(SurfaceArea) as total_population from country 
group by Continent having sum(Population)>500000 limit 10;

-- Task 4
-- As a data analyst at a film rental company using the Sakila database, you have been assigned to 
-- generate analytical insights about rental behaviour across film categories. 
-- To achieve this, analyze rental duration and rental rate by film category using SQL aggregation functions.
-- This analysis will help identify trends by genre and support data-driven pricing decisions that could improve revenue 
-- and customer satisfaction.

use sakila;
select name as Category_name, max(rental_duration) as max_rental_duration,min(rental_duration) as min_rental_duration,
avg(rental_duration) as avg_rental_duration,max(rental_rate) as max_rental_rate,min(rental_rate) as min_rental_rate ,
avg(rental_rate) as avg_rental_rate 
from film join category   group by Category_name;

-- Task 5
-- Use sakila;
-- Continuing with Task 4, it is required to compare the collected min, max, and average values that 
-- describe the rental behaviour of films with the min, max, and average values of all movies, without grouping. 

select max(rental_duration) as max_rental_duration, min(rental_duration) as min_rental_duration, avg(rental_duration) as avg_rental_duration,
 max(rental_rate) as max_rental_rate, min(rental_rate) as min_rental_rate, avg(rental_rate) as avg_rental_rate from film;

-- Task 6
-- USE world;
-- Population density is a useful metric in census studies because it shows how the population is distributed across the land area. It can help policymakers and researchers understand patterns related to urban planning, resource allocation, infrastructure, socio-economic policy, and environmental impact.
-- In this task, you will compare two different ways of classifying countries:
-- Approach A: National Population Density
-- Approach B: Average City Population
-- These two approaches measure different things.
-- Approach A measures population density based on the total country population and land area. 
-- Approach B measures the average population size of cities in each country.
-- Approach A
-- This method calculates the national population density for each country.
-- Formula:
-- Population Density = Total Population / Surface Area
-- Classification:
-- High Density: 100 people per unit area or more
-- Medium Density: 50 to less than 100 people per unit area
-- Low Density: Less than 50 pe	ople per unit area
-- This approach is helpful for understanding national-level population distribution.

use world;
select Continent,Name as country_name,Population,SurfaceArea,Population/SurfaceArea as population_density, 
case 
when Population/SurfaceArea > 100 then 'High Density'
when Population/SurfaceArea >=50 then 'Medium Density'
else 'Low Density'
end as density_classification
from country;

-- Approach B:
-- This method calculates the average city population for each country.
-- Formula: Average City Population = Average population of cities within the country
-- Classification:
-- High Urban Population: Average city population of 500,000 or more
-- Medium Urban Population: Average city population from 100,000 to less than 500,000
-- Low Urban Population: Average city population below 100,000
-- This approach is helpful for understanding the average size of cities within each country.
-- It is related to urban analysis, but it is not the same as population density because it does not divide the population by land area.

use world;
select continent, co.Name as country_name, avg(c.population) as avg_city_population,
case 
when avg(c.population) >= 5000000 then 'High_population_classification'
when avg(c.population) >= 1000000 then 'Medium_population_classification'
else                                      'Low_population_classification' 
end as urban_population_classification

from country as co join city as c on co.Code = c.CountryCode
group by co.Name, continent order by avg_city_population desc;








  