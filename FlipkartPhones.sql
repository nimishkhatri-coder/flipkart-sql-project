create database projects;
use projects;
select * from flipkartphones;
alter table flipkartphones rename column `Img Name` to PhoneName;
alter table flipkartphones rename column `ï»¿Img Url` to Url;
alter table flipkartphones rename column `Total Ratings` to TotalRatings;
alter table flipkartphones rename column `Total Reviews` to TotalReviews;
alter table flipkartphones rename column `Discounted Price` to DiscountedPrice;
alter table flipkartphones rename column `Actual Price` to ActualPrice;
#Top 10 Most Expensive Phones (Actual Price):
select PhoneName, ActualPrice from flipkartphones order by ActualPrice desc limit 10;
#Most Popular Phones (by Ratings Count):
select PhoneName, TotalRatings from flipkartphones order by TotalRatings desc limit 10;
#Average Discount Percentage by Brand:
select substring_index(PhoneName, ' ', 1) as Brand, avg((ActualPrice - DiscountedPrice) * 100.0 / ActualPrice) as AvgDiscount
from flipkartphones group by Brand order by AvgDiscount desc;
#Phones with Rating is less then 4.5 but Price is more then 50,000:
select PhoneName, Ratings, DiscountedPrice from flipkartphones where Ratings < 4.5 and DiscountedPrice > 50000;
