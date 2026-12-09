AIRBNB MARKET PERFORMANCE AND LISTING INSIGHTS
PROJECT README

1. PROJECT OVERVIEW
This project analyses Airbnb listings and review activity across 10 cities:
Bangkok, Cape Town, Hong Kong, Istanbul, Mexico City, New York, Paris,
Rio de Janeiro, Rome and Sydney.

The project explores listing distribution, room and property types, pricing,
host performance, guest ratings and review activity.

2. DATASETS
- Listings: 279,712 records and 33 columns.
- Reviews: 5,373,143 records and 6 columns.

3. TOOLS USED
- Python: data inspection, cleaning, analysis and chart creation.
- SQL: querying and data validation.
- Power BI: dashboard development.

4. PROJECT FILES
- Airbnb_Week1_Final_Analysis.ipynb: Python analysis notebook.
- Airbnb_Week1_Final_Queries_Complete.sql: SQL queries.
- Listings_Cleaned.csv: cleaned listings dataset.
- Reviews_Cleaned.csv: cleaned reviews dataset.
- Python_Outputs: charts, CSV summary tables and analysis report.
- Airbnb_Market_Analysis_Final.pbix: final Power BI dashboard.

5. DATA QUALITY CHECKS
- No duplicate listing IDs were found.
- 160 duplicate review IDs were identified.
- No fully duplicated rows were found in either dataset.
- All review listing IDs matched listing IDs in the Listings dataset.
- Missing values were identified and reviewed.
- Date columns were converted to datetime format.

6. KEY FINDINGS
- Paris had the highest number of listings: 64,690.
- Hong Kong had the lowest number of listings: 7,087.
- Entire-place listings were the most common room type.
- Mexico City had the highest average guest rating: 94.84.
- Hong Kong had the lowest average guest rating: 89.71.
- 2019 had the highest review activity: 1,633,546 reviews.
- October had the highest monthly review activity: 552,877 reviews.
- Superhosts had a higher average rating than non-superhosts.

7. LIMITATIONS
- Prices are in different local currencies and should not be compared directly
  across cities.
- Missing values exist in several columns.
- Review text was not provided, so sentiment analysis was not possible.
- Occupancy, revenue and profit could not be calculated from the available data.

8. HOW TO VIEW THE PROJECT
- Open the .ipynb file in Jupyter Notebook.
- Open the .sql file in an SQL editor.
- Open the .pbix file in Power BI Desktop.
- The Python_Outputs folder contains supporting charts, summary tables
  and the analysis report.

END OF README
