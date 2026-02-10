use world;
## Question 1 : Count how many cities are there in each country?
## Answer: 
          select co.name as CountryName,
          count(ci.ID) as CityCount
          from country co
          join city ci on ci.CountryCode=co.country_code
          group by co.name
          order by citycount desc;
          
## Question 2 : Display all continents having more than 30 countries
## Answer:
           select continent,
           count(*) as CountryCount
           from country
           group by continent
           having count(*)>30;    
           
## Question 3 : List regions whose total population exceeds 200 million.
## Answer:
           Select region,
           sum(Population) As TotalPopulation
           from Country
           group by region
           having sum(Population)>200000000;  
           
## Question 4 : Find the top 5 continents by average GNP per country
## Answer
		Select continent, Avg(GNP) As AvgGNP
         from country
         group by continent
         order by AvgGNP desc;
		
## Question 5 : Find the total number of official languages spoken in each continent.
## Answer:
          select Continent,
          Count(Language) As OfficialLanguage
          from country c
          left join countrylanguage cl on cl.CountryCode=c.country_code
          where IsOfficial is true
          group by Continent
          order by officialLanguage desc;
          
## Question 6 : Find the maximum and minimum GNP for each continent.
## Answer:
           Select Continent,
           Max(GNP) as MaxGNP,
           min(Gnp) as MinGNP
           from country
           group by continent;
           
## Question 7 : Find the country with the highest average city population.
## Answer:
             SELECT co.Name AS Country,AVG(ci.Population) AS AvgCityPopulation
             FROM country co 
			 JOIN city ci ON co.country_code = ci.CountryCode
             GROUP BY co.Name
             ORDER BY AvgCityPopulation DESC
             LIMIT 1;
             

## Question 8 : List continents where the average city population is greater than 200,000.
## Answer:
            select co.continent,
            Avg(ci.Population) as  CityPopulation
            from country co
            join city ci on co.country_code = ci.CountryCode
            group by co.continent
             Having avg(ci.Population)>300000;
           
## Question 9 : Find the total population and average life expectancy for each continent, ordered by average life expectancy descending.
## Answer: 
           select continent,
           sum(population) as TotalPopulation,
           avg(LifeExpectancy) As AvgLifeExpectancy
           from country
           group by continent
           order by AvgLifeExpectancy desc;
           
## Question 10 : Find the top 3 continents with the highest average life expectancy, but only include those where the total population is over 200 million.
## Answer:
           select continent,
           sum(population) as TotalPopulation,
           avg(LifeExpectancy) As AvgLifeExpectancy
           from country
           group by continent
           having sum(population)>200000000
           order by AvgLifeExpectancy desc
           limit 3;
          