use world;
select * from country;
select * from country where Continent='Europe';
select * from countrylanguage where Language = 'English' and Isofficial= 'T' and Percentage >=70;
select * from country where IndepYear between 1700 and 1799;
select Name,CountryCode,District from city where CountryCode = 'IND' and District  in  ('Delhi' , 'Punjab');