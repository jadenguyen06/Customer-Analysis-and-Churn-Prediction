Select Gender, Count(Gender) as TotalCount, Count(Gender)*100.0/ (Select Count (*) From stg_Churn) as Percentage

From stg_Churn
Group by Gender

Select Contract, Count(Contract) as TotalCount, Count(Contract)*100.0/ (Select Count (*) From stg_Churn) as Percentage
From stg_Churn
Group by Contract

Select Customer_Status, Count(Customer_Status) as TotalCount, Sum(Total_Revenue) as TotalRev, Sum(Total_Revenue)*100.0/ (Select Sum(Total_Revenue) From stg_Churn) as Percentage
From stg_Churn
Group by Customer_Status

Select State, Count(State) as TotalCount, Count(State)*100.0/ (Select Count (*) From stg_Churn) as Percentage
From stg_Churn
Group by State
Order by Percentage desc