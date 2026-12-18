Windows PowerShell
Copyright (C) Microsoft Corporation. All rights reserved.

Install the latest PowerShell for new features and improvements! https://aka.ms/PSWindows

PS C:\Users\ammur> & "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -p
Enter password: **********
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 18
Server version: 8.0.43 MySQL Community Server - GPL

Copyright (c) 2000, 2025, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> USE financial_risk_db;
Database changed
mysql> SHOW TABLES;
+--------------------------------+
| Tables_in_financial_risk_db    |
+--------------------------------+
| country_info                   |
| economic_indicators            |
| financial_risk_indicators      |
| financial_risk_indicators_data |
+--------------------------------+
4 rows in set (0.02 sec)

mysql> SELECT COUNT(*) FROM financial_risk_indicators;
+----------+
| COUNT(*) |
+----------+
|        0 |
+----------+
1 row in set (0.00 sec)

mysql>
mysql> SELECT COUNT(*) FROM financial_risk_indicators_data;
+----------+
| COUNT(*) |
+----------+
|     4053 |
+----------+
1 row in set (0.01 sec)

mysql>
mysql> SELECT COUNT(*) FROM economic_indicators;
+----------+
| COUNT(*) |
+----------+
|        0 |
+----------+
1 row in set (0.00 sec)

mysql> CREATE TABLE financial_risk_import
    -> LIKE financial_risk_indicators_data;
Query OK, 0 rows affected (0.07 sec)

mysql> SHOW TABLES;
+--------------------------------+
| Tables_in_financial_risk_db    |
+--------------------------------+
| country_info                   |
| economic_indicators            |
| financial_risk_import          |
| financial_risk_indicators      |
| financial_risk_indicators_data |
+--------------------------------+
5 rows in set (0.00 sec)

mysql> SET GLOBAL local_infile = 1;
Query OK, 0 rows affected (0.00 sec)

mysql> SHOW VARIABLES LIKE 'local_infile';
+---------------+-------+
| Variable_name | Value |
+---------------+-------+
| local_infile  | ON    |
+---------------+-------+
1 row in set (0.01 sec)

mysql> exit;
Bye
PS C:\Users\ammur> & "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" --local-infile=1 -u root -p
Enter password: **********
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 19
Server version: 8.0.43 MySQL Community Server - GPL

Copyright (c) 2000, 2025, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> USE financial_risk_db;
Database changed
mysql> LOAD DATA LOCAL INFILE 'C:/Users/ammur/Financial_Risk_Assessment/data/processed/financial_risk_indicators_long_2000_2025.csv'
    -> INTO TABLE financial_risk_import
    -> CHARACTER SET utf8mb4
    -> FIELDS TERMINATED BY ','
    -> OPTIONALLY ENCLOSED BY '"'
    -> LINES TERMINATED BY '\n'
    -> IGNORE 1 ROWS
    -> (
    ->     Country_Code,
    ->     Country_Name,
    ->     Year,
    ->     Indicator_Code,
    ->     Indicator_Name,
    ->     Dimension,
    ->     Unit,
    ->     @value
    -> )
    -> SET Value = NULLIF(TRIM(@value), '');
Query OK, 5200 rows affected, 1147 warnings (0.30 sec)
Records: 5200  Deleted: 0  Skipped: 0  Warnings: 1147

mysql> SELECT COUNT(*) FROM financial_risk_import;
+----------+
| COUNT(*) |
+----------+
|     5200 |
+----------+
1 row in set (0.01 sec)

mysql>
mysql> SELECT COUNT(*)
    -> FROM financial_risk_import
    -> WHERE Value IS NULL;
+----------+
| COUNT(*) |
+----------+
|        0 |
+----------+
1 row in set (0.01 sec)

mysql> SELECT COUNT(*)
    -> FROM financial_risk_import
    -> WHERE Value = 0;
+----------+
| COUNT(*) |
+----------+
|     1147 |
+----------+
1 row in set (0.02 sec)

mysql> SELECT *
    -> FROM financial_risk_import
    -> WHERE Value = 0
    -> LIMIT 10;
+--------------+--------------+------+-------------------+--------------------------------+-----------+----------------------------------------------------+-------+
| Country_Code | Country_Name | Year | Indicator_Code    | Indicator_Name                 | Dimension | Unit                                               | Value |
+--------------+--------------+------+-------------------+--------------------------------+-----------+----------------------------------------------------+-------+
| AUS          | Australia    | 2000 | DT.DOD.DECT.GN.ZS | External_Debt                  | External  | % of GNI                                           |     0 |
| AUS          | Australia    | 2000 | DT.DOD.DSTC.IR.ZS | Short_Term_Debt                | External  | % of total external debt                           |     0 |
| AUS          | Australia    | 2000 | DT.TDS.DPPF.XP.ZS | Debt_Service_PPG_IMF           | External  | % of exports of goods, services and primary income |     0 |
| AUS          | Australia    | 2000 | FB.AST.NPER.ZS    | Non_Performing_Loans           | Banking   | % of gross loans                                   |     0 |
| AUS          | Australia    | 2000 | FB.BNK.CAPA.ZS    | Bank_Capital_to_Assets         | Banking   | %                                                  |     0 |
| AUS          | Australia    | 2000 | FD.RES.LIQU.AS.ZS | Bank_Liquid_Reserves_to_Assets | Banking   | %                                                  |     0 |
| AUS          | Australia    | 2001 | DT.DOD.DECT.GN.ZS | External_Debt                  | External  | % of GNI                                           |     0 |
| AUS          | Australia    | 2001 | DT.DOD.DSTC.IR.ZS | Short_Term_Debt                | External  | % of total external debt                           |     0 |
| AUS          | Australia    | 2001 | DT.TDS.DPPF.XP.ZS | Debt_Service_PPG_IMF           | External  | % of exports of goods, services and primary income |     0 |
| AUS          | Australia    | 2001 | FB.AST.NPER.ZS    | Non_Performing_Loans           | Banking   | % of gross loans                                   |     0 |
+--------------+--------------+------+-------------------+--------------------------------+-----------+----------------------------------------------------+-------+
10 rows in set (0.00 sec)

mysql> TRUNCATE TABLE financial_risk_import;
Query OK, 0 rows affected (0.13 sec)

mysql> LOAD DATA LOCAL INFILE 'C:/Users/ammur/Financial_Risk_Assessment/data/processed/financial_risk_indicators_long_2000_2025.csv'
    -> INTO TABLE financial_risk_import
    -> CHARACTER SET utf8mb4
    -> FIELDS TERMINATED BY ','
    -> OPTIONALLY ENCLOSED BY '"'
    -> LINES TERMINATED BY '\n'
    -> IGNORE 1 ROWS
    -> (
    ->     Country_Code,
    ->     Country_Name,
    ->     Year,
    ->     Indicator_Code,
    ->     Indicator_Name,
    ->     Dimension,
    ->     Unit,
    ->     @value
    -> )
    -> SET Value = CASE
    ->     WHEN LOWER(TRIM(@value)) IN ('', 'nan', 'null') THEN NULL
    ->     ELSE CAST(TRIM(@value) AS DOUBLE)
    -> END;
Query OK, 5200 rows affected (0.23 sec)
Records: 5200  Deleted: 0  Skipped: 0  Warnings: 0

mysql> SELECT COUNT(*) FROM financial_risk_import;
+----------+
| COUNT(*) |
+----------+
|     5200 |
+----------+
1 row in set (0.01 sec)

mysql>
mysql> SELECT COUNT(*) FROM financial_risk_import
    -> WHERE Value IS NULL;
+----------+
| COUNT(*) |
+----------+
|        0 |
+----------+
1 row in set (0.01 sec)

mysql>
mysql> SELECT COUNT(*) FROM financial_risk_import
    -> WHERE Value = 0;
+----------+
| COUNT(*) |
+----------+
|     1147 |
+----------+
1 row in set (0.01 sec)

mysql> CREATE TABLE financial_risk_import_check
    -> LIKE financial_risk_import;
Query OK, 0 rows affected (0.05 sec)

mysql>
mysql> ALTER TABLE financial_risk_import_check
    -> MODIFY COLUMN Value VARCHAR(50);
Query OK, 0 rows affected (0.09 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> LOAD DATA LOCAL INFILE 'C:/Users/ammur/Financial_Risk_Assessment/data/processed/financial_risk_indicators_long_2000_2025.csv'
    -> INTO TABLE financial_risk_import_check
    -> CHARACTER SET utf8mb4
    -> FIELDS TERMINATED BY ','
    -> OPTIONALLY ENCLOSED BY '"'
    -> LINES TERMINATED BY '\n'
    -> IGNORE 1 ROWS
    -> (
    ->     Country_Code,
    ->     Country_Name,
    ->     Year,
    ->     Indicator_Code,
    ->     Indicator_Name,
    ->     Dimension,
    ->     Unit,
    ->     Value
    -> );
Query OK, 5200 rows affected (0.27 sec)
Records: 5200  Deleted: 0  Skipped: 0  Warnings: 0

mysql> SELECT Value, COUNT(*)
    -> FROM financial_risk_import_check
    -> GROUP BY Value
    -> ORDER BY COUNT(*) DESC
    -> LIMIT 15;
+--------------------+----------+
| Value              | COUNT(*) |
+--------------------+----------+
                  |     1147 |
               |       26 |
              |        3 |
             |        2 |
              |        2 |
             |        2 |
             |        2 |
              |        2 |
              |        2 |
             |        2 |
 |        1 |517268
  |        1 |0869
   |        1 |18
            |        1 |
   |        1 |15
+--------------------+----------+
15 rows in set (0.04 sec)

mysql> TRUNCATE TABLE financial_risk_import;
Query OK, 0 rows affected (0.06 sec)

mysql> LOAD DATA LOCAL INFILE 'C:/Users/ammur/Financial_Risk_Assessment/data/processed/financial_risk_indicators_long_2000_2025.csv'
    -> INTO TABLE financial_risk_import
    -> CHARACTER SET utf8mb4
    -> FIELDS TERMINATED BY ','
    -> OPTIONALLY ENCLOSED BY '"'
    -> LINES TERMINATED BY '\n'
    -> IGNORE 1 ROWS
    -> (
    ->     Country_Code,
    ->     Country_Name,
    ->     Year,
    ->     Indicator_Code,
    ->     Indicator_Name,
    ->     Dimension,
    ->     Unit,
    ->     @value
    -> )
    -> SET Value = CASE
    ->     WHEN TRIM(REPLACE(REPLACE(@value, '\r', ''), '\n', '')) = ''
    ->     THEN NULL
    ->     ELSE CAST(TRIM(REPLACE(REPLACE(@value, '\r', ''), '\n', '')) AS DOUBLE)
    -> END;
Query OK, 5200 rows affected (0.24 sec)
Records: 5200  Deleted: 0  Skipped: 0  Warnings: 0

mysql> SELECT COUNT(*) FROM financial_risk_import;
+----------+
| COUNT(*) |
+----------+
|     5200 |
+----------+
1 row in set (0.00 sec)

mysql>
mysql> SELECT COUNT(*) FROM financial_risk_import
    -> WHERE Value IS NULL;
+----------+
| COUNT(*) |
+----------+
|     1147 |
+----------+
1 row in set (0.01 sec)

mysql>
mysql> SELECT COUNT(*) FROM financial_risk_import
    -> WHERE Value = 0;
+----------+
| COUNT(*) |
+----------+
|        0 |
+----------+
1 row in set (0.02 sec)

mysql> SELECT COUNT(*) AS Duplicate_Records
    -> FROM (
    ->     SELECT Country_Code, Year, Indicator_Code
    ->     FROM financial_risk_import
    ->     GROUP BY Country_Code, Year, Indicator_Code
    ->     HAVING COUNT(*) > 1
    -> ) AS duplicates;
+-------------------+
| Duplicate_Records |
+-------------------+
|                 0 |
+-------------------+
1 row in set (0.03 sec)

mysql> SELECT COUNT(DISTINCT Country_Code) AS Countries,
    ->        COUNT(DISTINCT Indicator_Code) AS Indicators,
    ->        MIN(Year) AS Start_Year,
    ->        MAX(Year) AS End_Year
    -> FROM financial_risk_import;
+-----------+------------+------------+----------+
| Countries | Indicators | Start_Year | End_Year |
+-----------+------------+------------+----------+
|        10 |         20 |       2000 |     2025 |
+-----------+------------+------------+----------+
1 row in set (0.07 sec)

mysql> RENAME TABLE financial_risk_indicators_data
    -> TO financial_risk;
Query OK, 0 rows affected (0.03 sec)

mysql> CREATE TABLE financial_risk_indicators_data
    -> LIKE financial_risk_import;
Query OK, 0 rows affected (0.06 sec)

mysql> INSERT INTO financial_risk_indicators_data
    -> SELECT *
    -> FROM financial_risk_import;
Query OK, 5200 rows affected (0.21 sec)
Records: 5200  Duplicates: 0  Warnings: 0

mysql> SELECT COUNT(*) FROM financial_risk_indicators_data;
+----------+
| COUNT(*) |
+----------+
|     5200 |
+----------+
1 row in set (0.01 sec)

mysql>
mysql> SELECT COUNT(*)
    -> FROM financial_risk_indicators_data
    -> WHERE Value IS NULL;
+----------+
| COUNT(*) |
+----------+
|     1147 |
+----------+
1 row in set (0.01 sec)

mysql> SELECT
    ->     COUNT(DISTINCT Country_Code) AS Total_Countries,
    ->     COUNT(DISTINCT Indicator_Code) AS Total_Indicators,
    ->     MIN(Year) AS Starting_Year,
    ->     MAX(Year) AS Ending_Year
    -> FROM financial_risk_indicators_data;
+-----------------+------------------+---------------+-------------+
| Total_Countries | Total_Indicators | Starting_Year | Ending_Year |
+-----------------+------------------+---------------+-------------+
|              10 |               20 |          2000 |        2025 |
+-----------------+------------------+---------------+-------------+
1 row in set (0.05 sec)

mysql> SELECT COUNT(*) AS Duplicate_Records
    -> FROM (
    ->     SELECT Country_Code, Year, Indicator_Code
    ->     FROM financial_risk_indicators_data
    ->     GROUP BY Country_Code, Year, Indicator_Code
    ->     HAVING COUNT(*) > 1
    -> ) AS duplicates;
+-------------------+
| Duplicate_Records |
+-------------------+
|                 0 |
+-------------------+
1 row in set (0.06 sec)

mysql> SELECT
    ->     Country_Name,
    ->     COUNT(*) AS Total_Records,
    ->     SUM(CASE WHEN Value IS NULL THEN 1 ELSE 0 END) AS Missing_Values
    -> FROM financial_risk_indicators_data
    -> GROUP BY Country_Name
    -> ORDER BY Country_Name;
+----------------+---------------+----------------+
| Country_Name   | Total_Records | Missing_Values |
+----------------+---------------+----------------+
| Australia      |           520 |            109 |
| Brazil         |           520 |             57 |
| China          |           520 |            125 |
| Germany        |           520 |            208 |
| India          |           520 |             63 |
| Indonesia      |           520 |            105 |
| Japan          |           520 |            197 |
| South Africa   |           520 |             41 |
| United Kingdom |           520 |            135 |
| United States  |           520 |            107 |
+----------------+---------------+----------------+
10 rows in set (0.04 sec)

mysql> SELECT
    ->     Country_Name,
    ->     Indicator_Name,
    ->     Dimension,
    ->     ROUND(AVG(Value), 2) AS Average_Value,
    ->     COUNT(Value) AS Available_Records
    -> FROM financial_risk_indicators_data
    -> GROUP BY
    ->     Country_Name,
    ->     Indicator_Name,
    ->     Dimension
    -> ORDER BY
    ->     Country_Name,
    ->     Dimension,
    ->     Indicator_Name;
+----------------+--------------------------------+---------------+------------------+-------------------+
| Country_Name   | Indicator_Name                 | Dimension     | Average_Value    | Available_Records |
+----------------+--------------------------------+---------------+------------------+-------------------+
| Australia      | Bank_Capital_to_Assets         | Banking       |             5.31 |                20 |
| Australia      | Bank_Liquid_Reserves_to_Assets | Banking       |             3.23 |                25 |
| Australia      | Domestic_Credit_Private_Sector | Banking       |           121.92 |                26 |
| Australia      | Non_Performing_Loans           | Banking       |             1.14 |                20 |
| Australia      | Current_Account_Balance        | External      |            -3.29 |                26 |
| Australia      | Debt_Service_PPG_IMF           | External      |             NULL |                 0 |
| Australia      | External_Debt                  | External      |             NULL |                 0 |
| Australia      | Foreign_Reserves               | External      |   46204683553.23 |                26 |
| Australia      | Official_Exchange_Rate         | External      |             1.36 |                26 |
| Australia      | Reserves_Months_Imports        | External      |             1.81 |                26 |
| Australia      | Short_Term_Debt                | External      |             NULL |                 0 |
| Australia      | Government_Debt                | Fiscal        |            38.19 |                23 |
| Australia      | Government_Expense             | Fiscal        |            26.35 |                23 |
| Australia      | Interest_Payments_Revenue      | Fiscal        |             2.99 |                23 |
| Australia      | Tax_Revenue                    | Fiscal        |            22.87 |                23 |
| Australia      | GDP_Growth                     | Macroeconomic |             2.73 |                26 |
| Australia      | GDP_Per_Capita_Growth          | Macroeconomic |             1.23 |                26 |
| Australia      | Inflation                      | Macroeconomic |             2.87 |                26 |
| Australia      | Real_Interest_Rate             | Macroeconomic |             3.69 |                20 |
| Australia      | Unemployment                   | Macroeconomic |             5.26 |                26 |
| Brazil         | Bank_Capital_to_Assets         | Banking       |             9.44 |                21 |
| Brazil         | Bank_Liquid_Reserves_to_Assets | Banking       |            25.73 |                25 |
| Brazil         | Domestic_Credit_Private_Sector | Banking       |            53.58 |                26 |
| Brazil         | Non_Performing_Loans           | Banking       |             2.98 |                21 |
| Brazil         | Current_Account_Balance        | External      |            -2.13 |                26 |
| Brazil         | Debt_Service_PPG_IMF           | External      |            14.78 |                26 |
| Brazil         | External_Debt                  | External      |            28.09 |                26 |
| Brazil         | Foreign_Reserves               | External      |  254236248387.06 |                26 |
| Brazil         | Official_Exchange_Rate         | External      |             3.18 |                26 |
| Brazil         | Reserves_Months_Imports        | External      |             9.89 |                26 |
| Brazil         | Short_Term_Debt                | External      |            28.84 |                25 |
| Brazil         | Government_Debt                | Fiscal        |            75.18 |                15 |
| Brazil         | Government_Expense             | Fiscal        |            30.99 |                14 |
| Brazil         | Interest_Payments_Revenue      | Fiscal        |            30.81 |                15 |
| Brazil         | Tax_Revenue                    | Fiscal        |            14.05 |                15 |
| Brazil         | GDP_Growth                     | Macroeconomic |             2.38 |                26 |
| Brazil         | GDP_Per_Capita_Growth          | Macroeconomic |             1.53 |                26 |
| Brazil         | Inflation                      | Macroeconomic |             6.23 |                26 |
| Brazil         | Real_Interest_Rate             | Macroeconomic |            34.92 |                26 |
| Brazil         | Unemployment                   | Macroeconomic |             9.68 |                26 |
| China          | Bank_Capital_to_Assets         | Banking       |             7.27 |                 8 |
| China          | Bank_Liquid_Reserves_to_Assets | Banking       |             NULL |                 0 |
| China          | Domestic_Credit_Private_Sector | Banking       |           138.11 |                25 |
| China          | Non_Performing_Loans           | Banking       |              1.5 |                15 |
| China          | Current_Account_Balance        | External      |             3.09 |                26 |
| China          | Debt_Service_PPG_IMF           | External      |             1.76 |                26 |
| China          | External_Debt                  | External      |             12.9 |                26 |
| China          | Foreign_Reserves               | External      | 2454558086240.66 |                26 |
| China          | Official_Exchange_Rate         | External      |             7.14 |                26 |
| China          | Reserves_Months_Imports        | External      |            15.47 |                26 |
| China          | Short_Term_Debt                | External      |            25.34 |                25 |
| China          | Government_Debt                | Fiscal        |             NULL |                 0 |
| China          | Government_Expense             | Fiscal        |             NULL |                 0 |
| China          | Interest_Payments_Revenue      | Fiscal        |             3.31 |                17 |
| China          | Tax_Revenue                    | Fiscal        |             8.96 |                20 |
| China          | GDP_Growth                     | Macroeconomic |             8.07 |                26 |
| China          | GDP_Per_Capita_Growth          | Macroeconomic |             7.58 |                26 |
| China          | Inflation                      | Macroeconomic |             1.94 |                26 |
| China          | Real_Interest_Rate             | Macroeconomic |             2.24 |                25 |
| China          | Unemployment                   | Macroeconomic |             4.49 |                26 |
| Germany        | Bank_Capital_to_Assets         | Banking       |             7.29 |                 4 |
| Germany        | Bank_Liquid_Reserves_to_Assets | Banking       |             NULL |                 0 |
| Germany        | Domestic_Credit_Private_Sector | Banking       |            88.94 |                23 |
| Germany        | Non_Performing_Loans           | Banking       |             1.61 |                 4 |
| Germany        | Current_Account_Balance        | External      |             5.37 |                26 |
| Germany        | Debt_Service_PPG_IMF           | External      |             NULL |                 0 |
| Germany        | External_Debt                  | External      |             NULL |                 0 |
| Germany        | Foreign_Reserves               | External      |  204664632483.61 |                26 |
| Germany        | Official_Exchange_Rate         | External      |             0.86 |                26 |
| Germany        | Reserves_Months_Imports        | External      |             1.64 |                26 |
| Germany        | Short_Term_Debt                | External      |             NULL |                 0 |
| Germany        | Government_Debt                | Fiscal        |             NULL |                 0 |
| Germany        | Government_Expense             | Fiscal        |             29.3 |                23 |
| Germany        | Interest_Payments_Revenue      | Fiscal        |                4 |                25 |
| Germany        | Tax_Revenue                    | Fiscal        |            11.43 |                25 |
| Germany        | GDP_Growth                     | Macroeconomic |             1.08 |                26 |
| Germany        | GDP_Per_Capita_Growth          | Macroeconomic |             1.02 |                26 |
| Germany        | Inflation                      | Macroeconomic |             1.91 |                26 |
| Germany        | Real_Interest_Rate             | Macroeconomic |             NULL |                 0 |
| Germany        | Unemployment                   | Macroeconomic |             6.11 |                26 |
| India          | Bank_Capital_to_Assets         | Banking       |             7.04 |                17 |
| India          | Bank_Liquid_Reserves_to_Assets | Banking       |             6.92 |                10 |
| India          | Domestic_Credit_Private_Sector | Banking       |            41.94 |                26 |
| India          | Non_Performing_Loans           | Banking       |             5.42 |                17 |
| India          | Current_Account_Balance        | External      |            -1.23 |                26 |
| India          | Debt_Service_PPG_IMF           | External      |              5.5 |                26 |
| India          | External_Debt                  | External      |            19.66 |                26 |
| India          | Foreign_Reserves               | External      |  338909490511.06 |                26 |
| India          | Official_Exchange_Rate         | External      |            59.08 |                26 |
| India          | Reserves_Months_Imports        | External      |             8.42 |                26 |
| India          | Short_Term_Debt                | External      |            18.02 |                25 |
| India          | Government_Debt                | Fiscal        |            54.69 |                19 |
| India          | Government_Expense             | Fiscal        |            15.57 |                20 |
| India          | Interest_Payments_Revenue      | Fiscal        |             28.7 |                20 |
| India          | Tax_Revenue                    | Fiscal        |            10.14 |                20 |
| India          | GDP_Growth                     | Macroeconomic |             6.25 |                26 |
| India          | GDP_Per_Capita_Growth          | Macroeconomic |             4.86 |                26 |
| India          | Inflation                      | Macroeconomic |             5.95 |                26 |
| India          | Real_Interest_Rate             | Macroeconomic |             4.89 |                23 |
| India          | Unemployment                   | Macroeconomic |             7.04 |                26 |
| Indonesia      | Bank_Capital_to_Assets         | Banking       |            10.81 |                21 |
| Indonesia      | Bank_Liquid_Reserves_to_Assets | Banking       |            27.36 |                25 |
| Indonesia      | Domestic_Credit_Private_Sector | Banking       |            35.59 |                17 |
| Indonesia      | Non_Performing_Loans           | Banking       |             2.66 |                21 |
| Indonesia      | Current_Account_Balance        | External      |             0.21 |                26 |
| Indonesia      | Debt_Service_PPG_IMF           | External      |             10.1 |                26 |
| Indonesia      | External_Debt                  | External      |            41.68 |                26 |
| Indonesia      | Foreign_Reserves               | External      |   93211227673.31 |                26 |
| Indonesia      | Official_Exchange_Rate         | External      |         11651.97 |                26 |
| Indonesia      | Reserves_Months_Imports        | External      |             5.92 |                26 |
| Indonesia      | Short_Term_Debt                | External      |            41.51 |                25 |
| Indonesia      | Government_Debt                | Fiscal        |            31.54 |                 4 |
| Indonesia      | Government_Expense             | Fiscal        |            16.53 |                 5 |
| Indonesia      | Interest_Payments_Revenue      | Fiscal        |            15.82 |                 5 |
| Indonesia      | Tax_Revenue                    | Fiscal        |            12.08 |                 6 |
| Indonesia      | GDP_Growth                     | Macroeconomic |              4.9 |                26 |
| Indonesia      | GDP_Per_Capita_Growth          | Macroeconomic |             3.72 |                26 |
| Indonesia      | Inflation                      | Macroeconomic |             5.67 |                26 |
| Indonesia      | Real_Interest_Rate             | Macroeconomic |             5.07 |                26 |
| Indonesia      | Unemployment                   | Macroeconomic |              5.2 |                26 |
| Japan          | Bank_Capital_to_Assets         | Banking       |             4.78 |                10 |
| Japan          | Bank_Liquid_Reserves_to_Assets | Banking       |            17.44 |                25 |
| Japan          | Domestic_Credit_Private_Sector | Banking       |           172.04 |                26 |
| Japan          | Non_Performing_Loans           | Banking       |             1.62 |                13 |
| Japan          | Current_Account_Balance        | External      |             3.04 |                26 |
| Japan          | Debt_Service_PPG_IMF           | External      |             NULL |                 0 |
| Japan          | External_Debt                  | External      |             NULL |                 0 |
| Japan          | Foreign_Reserves               | External      | 1075880463566.55 |                26 |
| Japan          | Official_Exchange_Rate         | External      |           112.38 |                26 |
| Japan          | Reserves_Months_Imports        | External      |            14.89 |                26 |
| Japan          | Short_Term_Debt                | External      |             NULL |                 0 |
| Japan          | Government_Debt                | Fiscal        |             NULL |                 0 |
| Japan          | Government_Expense             | Fiscal        |            16.91 |                23 |
| Japan          | Interest_Payments_Revenue      | Fiscal        |             NULL |                 0 |
| Japan          | Tax_Revenue                    | Fiscal        |             NULL |                 0 |
| Japan          | GDP_Growth                     | Macroeconomic |             0.78 |                26 |
| Japan          | GDP_Per_Capita_Growth          | Macroeconomic |             0.88 |                26 |
| Japan          | Inflation                      | Macroeconomic |             0.52 |                26 |
| Japan          | Real_Interest_Rate             | Macroeconomic |             2.24 |                18 |
| Japan          | Unemployment                   | Macroeconomic |             3.78 |                26 |
| South Africa   | Bank_Capital_to_Assets         | Banking       |             7.37 |                17 |
| South Africa   | Bank_Liquid_Reserves_to_Assets | Banking       |             3.97 |                25 |
| South Africa   | Domestic_Credit_Private_Sector | Banking       |           116.52 |                25 |
| South Africa   | Non_Performing_Loans           | Banking       |             4.16 |                17 |
| South Africa   | Current_Account_Balance        | External      |            -1.98 |                26 |
| South Africa   | Debt_Service_PPG_IMF           | External      |             6.42 |                26 |
| South Africa   | External_Debt                  | External      |            33.87 |                26 |
| South Africa   | Foreign_Reserves               | External      |   41103027353.12 |                26 |
| South Africa   | Official_Exchange_Rate         | External      |            11.19 |                26 |
| South Africa   | Reserves_Months_Imports        | External      |             4.33 |                26 |
| South Africa   | Short_Term_Debt                | External      |            84.75 |                25 |
| South Africa   | Government_Debt                | Fiscal        |            64.93 |                11 |
| South Africa   | Government_Expense             | Fiscal        |            29.76 |                23 |
| South Africa   | Interest_Payments_Revenue      | Fiscal        |            12.46 |                25 |
| South Africa   | Tax_Revenue                    | Fiscal        |            23.68 |                25 |
| South Africa   | GDP_Growth                     | Macroeconomic |             2.18 |                26 |
| South Africa   | GDP_Per_Capita_Growth          | Macroeconomic |             0.91 |                26 |
| South Africa   | Inflation                      | Macroeconomic |             5.17 |                26 |
| South Africa   | Real_Interest_Rate             | Macroeconomic |              4.5 |                26 |
| South Africa   | Unemployment                   | Macroeconomic |            26.04 |                26 |
| United Kingdom | Bank_Capital_to_Assets         | Banking       |             5.11 |                19 |
| United Kingdom | Bank_Liquid_Reserves_to_Assets | Banking       |             NULL |                 0 |
| United Kingdom | Domestic_Credit_Private_Sector | Banking       |           142.57 |                25 |
| United Kingdom | Non_Performing_Loans           | Banking       |             1.81 |                19 |
| United Kingdom | Current_Account_Balance        | External      |            -3.01 |                26 |
| United Kingdom | Debt_Service_PPG_IMF           | External      |             NULL |                 0 |
| United Kingdom | External_Debt                  | External      |             NULL |                 0 |
| United Kingdom | Foreign_Reserves               | External      |  118558119841.21 |                26 |
| United Kingdom | Official_Exchange_Rate         | External      |             0.67 |                26 |
| United Kingdom | Reserves_Months_Imports        | External      |              1.2 |                26 |
| United Kingdom | Short_Term_Debt                | External      |             NULL |                 0 |
| United Kingdom | Government_Debt                | Fiscal        |           128.46 |                25 |
| United Kingdom | Government_Expense             | Fiscal        |             39.3 |                24 |
| United Kingdom | Interest_Payments_Revenue      | Fiscal        |             7.52 |                25 |
| United Kingdom | Tax_Revenue                    | Fiscal        |            25.43 |                25 |
| United Kingdom | GDP_Growth                     | Macroeconomic |             1.67 |                26 |
| United Kingdom | GDP_Per_Capita_Growth          | Macroeconomic |             1.01 |                26 |
| United Kingdom | Inflation                      | Macroeconomic |             2.52 |                26 |
| United Kingdom | Real_Interest_Rate             | Macroeconomic |             0.88 |                15 |
| United Kingdom | Unemployment                   | Macroeconomic |             5.44 |                26 |
| United States  | Bank_Capital_to_Assets         | Banking       |             8.99 |                17 |
| United States  | Bank_Liquid_Reserves_to_Assets | Banking       |             9.48 |                25 |
| United States  | Domestic_Credit_Private_Sector | Banking       |           187.63 |                26 |
| United States  | Non_Performing_Loans           | Banking       |             1.87 |                17 |
| United States  | Current_Account_Balance        | External      |            -3.37 |                26 |
| United States  | Debt_Service_PPG_IMF           | External      |             NULL |                 0 |
| United States  | External_Debt                  | External      |             NULL |                 0 |
| United States  | Foreign_Reserves               | External      |   461030703153.4 |                26 |
| United States  | Official_Exchange_Rate         | External      |                1 |                26 |
| United States  | Reserves_Months_Imports        | External      |             1.53 |                26 |
| United States  | Short_Term_Debt                | External      |             NULL |                 0 |
| United States  | Government_Debt                | Fiscal        |             83.9 |                25 |
| United States  | Government_Expense             | Fiscal        |            23.07 |                24 |
| United States  | Interest_Payments_Revenue      | Fiscal        |            11.81 |                25 |
| United States  | Tax_Revenue                    | Fiscal        |            10.53 |                25 |
| United States  | GDP_Growth                     | Macroeconomic |             2.22 |                26 |
| United States  | GDP_Per_Capita_Growth          | Macroeconomic |             1.42 |                26 |
| United States  | Inflation                      | Macroeconomic |             2.58 |                25 |
| United States  | Real_Interest_Rate             | Macroeconomic |             2.66 |                22 |
| United States  | Unemployment                   | Macroeconomic |             5.64 |                26 |
+----------------+--------------------------------+---------------+------------------+-------------------+
200 rows in set (0.06 sec)

mysql> SELECT
    ->     Country_Name,
    ->     Dimension,
    ->     COUNT(*) AS Total_Indicators,
    ->     SUM(CASE WHEN Value IS NOT NULL THEN 1 ELSE 0 END)
    ->         AS Available_Indicators,
    ->     ROUND(AVG(Value), 2) AS Average_Value
    -> FROM financial_risk_indicators_data
    -> GROUP BY Country_Name, Dimension
    -> ORDER BY Country_Name, Dimension;
+----------------+---------------+------------------+----------------------+-----------------+
| Country_Name   | Dimension     | Total_Indicators | Available_Indicators | Average_Value   |
+----------------+---------------+------------------+----------------------+-----------------+
| Australia      | Banking       |              104 |                   91 |           37.14 |
| Australia      | External      |              182 |                  104 |  11551170888.28 |
| Australia      | Fiscal        |              104 |                   92 |            22.6 |
| Australia      | Macroeconomic |              130 |                  124 |            3.13 |
| Brazil         | Banking       |              104 |                   93 |            24.7 |
| Brazil         | External      |              182 |                  181 |  36520124089.41 |
| Brazil         | Fiscal        |              104 |                   59 |           37.87 |
| Brazil         | Macroeconomic |              130 |                  130 |           10.95 |
| China          | Banking       |              104 |                   48 |           73.61 |
| China          | External      |              182 |                  181 | 352588454386.41 |
| China          | Fiscal        |              104 |                   37 |            6.36 |
| China          | Macroeconomic |              130 |                  129 |            4.88 |
| Germany        | Banking       |              104 |                   31 |           67.13 |
| Germany        | External      |              182 |                  104 |  51166158122.87 |
| Germany        | Fiscal        |              104 |                   73 |           14.52 |
| Germany        | Macroeconomic |              130 |                  104 |            2.53 |
| India          | Banking       |              104 |                   70 |           19.59 |
| India          | External      |              182 |                  181 |  48683131249.26 |
| India          | Fiscal        |              104 |                   79 |           26.93 |
| India          | Macroeconomic |              130 |                  127 |            5.82 |
| Indonesia      | Banking       |              104 |                   84 |           18.71 |
| Indonesia      | External      |              182 |                  181 |  13389459806.63 |
| Indonesia      | Fiscal        |              104 |                   20 |           18.02 |
| Indonesia      | Macroeconomic |              130 |                  130 |            4.91 |
| Japan          | Banking       |              104 |                   74 |           67.27 |
| Japan          | External      |              182 |                  104 | 268970115924.22 |
| Japan          | Fiscal        |              104 |                   23 |           16.91 |
| Japan          | Macroeconomic |              130 |                  122 |             1.6 |
| South Africa   | Banking       |              104 |                   84 |           38.19 |
| South Africa   | External      |              182 |                  181 |   5904302291.16 |
| South Africa   | Fiscal        |              104 |                   84 |           27.41 |
| South Africa   | Macroeconomic |              130 |                  130 |            7.76 |
| United Kingdom | Banking       |              104 |                   63 |           58.66 |
| United Kingdom | External      |              182 |                  104 |  29639529960.02 |
| United Kingdom | Fiscal        |              104 |                   99 |           50.29 |
| United Kingdom | Macroeconomic |              130 |                  119 |            2.44 |
| United States  | Banking       |              104 |                   85 |           62.35 |
| United States  | External      |              182 |                  104 | 115257675788.14 |
| United States  | Fiscal        |              104 |                   99 |           32.42 |
| United States  | Macroeconomic |              130 |                  125 |            2.91 |
+----------------+---------------+------------------+----------------------+-----------------+
40 rows in set (0.09 sec)

mysql> SELECT
    ->     Year,
    ->     Indicator_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Value,
    ->     COUNT(Value) AS Available_Records
    -> FROM financial_risk_indicators_data
    -> GROUP BY Year, Indicator_Name
    -> ORDER BY Year, Indicator_Name;
+------+--------------------------------+-----------------+-------------------+
| Year | Indicator_Name                 | Average_Value   | Available_Records |
+------+--------------------------------+-----------------+-------------------+
| 2000 | Bank_Capital_to_Assets         |            NULL |                 0 |
| 2000 | Bank_Liquid_Reserves_to_Assets |            NULL |                 0 |
| 2000 | Current_Account_Balance        |           -0.71 |                10 |
| 2000 | Debt_Service_PPG_IMF           |            15.3 |                 5 |
| 2000 | Domestic_Credit_Private_Sector |          107.08 |                 8 |
| 2000 | External_Debt                  |           36.69 |                 5 |
| 2000 | Foreign_Reserves               |   93018886614.4 |                10 |
| 2000 | GDP_Growth                     |            4.43 |                10 |
| 2000 | GDP_Per_Capita_Growth          |            3.46 |                10 |
| 2000 | Government_Debt                |           48.93 |                 5 |
| 2000 | Government_Expense             |           23.37 |                 7 |
| 2000 | Inflation                      |            3.02 |                10 |
| 2000 | Interest_Payments_Revenue      |           14.95 |                 6 |
| 2000 | Non_Performing_Loans           |            NULL |                 0 |
| 2000 | Official_Exchange_Rate         |           859.6 |                10 |
| 2000 | Real_Interest_Rate             |            9.31 |                 9 |
| 2000 | Reserves_Months_Imports        |             4.3 |                10 |
| 2000 | Short_Term_Debt                |           61.56 |                 5 |
| 2000 | Tax_Revenue                    |           17.23 |                 6 |
| 2000 | Unemployment                   |            7.91 |                10 |
| 2001 | Bank_Capital_to_Assets         |            NULL |                 0 |
| 2001 | Bank_Liquid_Reserves_to_Assets |           13.02 |                 6 |
| 2001 | Current_Account_Balance        |           -0.43 |                10 |
| 2001 | Debt_Service_PPG_IMF           |           12.47 |                 5 |
| 2001 | Domestic_Credit_Private_Sector |          106.08 |                 9 |
| 2001 | External_Debt                  |           36.46 |                 5 |
| 2001 | Foreign_Reserves               | 102095219459.96 |                10 |
| 2001 | GDP_Growth                     |            2.82 |                10 |
| 2001 | GDP_Per_Capita_Growth          |            1.87 |                10 |
| 2001 | Government_Debt                |           55.83 |                 4 |
| 2001 | Government_Expense             |           23.74 |                 7 |
| 2001 | Inflation                      |            3.86 |                10 |
| 2001 | Interest_Payments_Revenue      |           14.49 |                 6 |
| 2001 | Non_Performing_Loans           |            NULL |                 0 |
| 2001 | Official_Exchange_Rate         |         1045.35 |                10 |
| 2001 | Real_Interest_Rate             |             8.9 |                 9 |
| 2001 | Reserves_Months_Imports        |            4.89 |                10 |
| 2001 | Short_Term_Debt                |           58.17 |                 5 |
| 2001 | Tax_Revenue                    |           16.38 |                 7 |
| 2001 | Unemployment                   |            7.98 |                10 |
| 2002 | Bank_Capital_to_Assets         |            NULL |                 0 |
| 2002 | Bank_Liquid_Reserves_to_Assets |           15.01 |                 6 |
| 2002 | Current_Account_Balance        |            0.09 |                10 |
| 2002 | Debt_Service_PPG_IMF           |           15.39 |                 5 |
| 2002 | Domestic_Credit_Private_Sector |           104.3 |                 9 |
| 2002 | External_Debt                  |           35.16 |                 5 |
| 2002 | Foreign_Reserves               | 124007973696.16 |                10 |
| 2002 | GDP_Growth                     |            3.15 |                10 |
| 2002 | GDP_Per_Capita_Growth          |            2.23 |                10 |
| 2002 | Government_Debt                |           52.17 |                 5 |
| 2002 | Government_Expense             |           23.02 |                 8 |
| 2002 | Inflation                      |               4 |                10 |
| 2002 | Interest_Payments_Revenue      |           15.35 |                 7 |
| 2002 | Non_Performing_Loans           |            NULL |                 0 |
| 2002 | Official_Exchange_Rate         |          951.15 |                10 |
| 2002 | Real_Interest_Rate             |            9.75 |                 9 |
| 2002 | Reserves_Months_Imports        |            5.89 |                10 |
| 2002 | Short_Term_Debt                |           49.53 |                 5 |
| 2002 | Tax_Revenue                    |           15.78 |                 7 |
| 2002 | Unemployment                   |            8.28 |                10 |
| 2003 | Bank_Capital_to_Assets         |            NULL |                 0 |
| 2003 | Bank_Liquid_Reserves_to_Assets |           13.09 |                 6 |
| 2003 | Current_Account_Balance        |           -0.12 |                10 |
| 2003 | Debt_Service_PPG_IMF           |           16.06 |                 5 |
| 2003 | Domestic_Credit_Private_Sector |          108.39 |                 9 |
| 2003 | External_Debt                  |           31.22 |                 5 |
| 2003 | Foreign_Reserves               | 165766595688.47 |                10 |
| 2003 | GDP_Growth                     |            3.68 |                10 |
| 2003 | GDP_Per_Capita_Growth          |            2.79 |                10 |
| 2003 | Government_Debt                |           51.96 |                 5 |
| 2003 | Government_Expense             |           23.31 |                 8 |
| 2003 | Inflation                      |            3.92 |                10 |
| 2003 | Interest_Payments_Revenue      |            13.4 |                 7 |
| 2003 | Non_Performing_Loans           |            NULL |                 0 |
| 2003 | Official_Exchange_Rate         |          876.26 |                10 |
| 2003 | Real_Interest_Rate             |            9.53 |                 9 |
| 2003 | Reserves_Months_Imports        |            6.27 |                10 |
| 2003 | Short_Term_Debt                |           53.63 |                 5 |
| 2003 | Tax_Revenue                    |           15.87 |                 7 |
| 2003 | Unemployment                   |            8.45 |                10 |
| 2004 | Bank_Capital_to_Assets         |            NULL |                 0 |
| 2004 | Bank_Liquid_Reserves_to_Assets |           11.72 |                 6 |
| 2004 | Current_Account_Balance        |           -0.31 |                10 |
| 2004 | Debt_Service_PPG_IMF           |           10.03 |                 5 |
| 2004 | Domestic_Credit_Private_Sector |          110.37 |                 9 |
| 2004 | External_Debt                  |           27.57 |                 5 |
| 2004 | Foreign_Reserves               |  209007718516.6 |                10 |
| 2004 | GDP_Growth                     |            4.71 |                10 |
| 2004 | GDP_Per_Capita_Growth          |            3.84 |                10 |
| 2004 | Government_Debt                |           58.11 |                 4 |
| 2004 | Government_Expense             |           23.23 |                 8 |
| 2004 | Inflation                      |            2.76 |                10 |
| 2004 | Interest_Payments_Revenue      |           11.92 |                 7 |
| 2004 | Non_Performing_Loans           |            NULL |                 0 |
| 2004 | Official_Exchange_Rate         |          911.37 |                10 |
| 2004 | Real_Interest_Rate             |            7.49 |                 9 |
| 2004 | Reserves_Months_Imports        |            6.19 |                10 |
| 2004 | Short_Term_Debt                |           44.64 |                 5 |
| 2004 | Tax_Revenue                    |           16.13 |                 7 |
| 2004 | Unemployment                   |             8.3 |                10 |
| 2005 | Bank_Capital_to_Assets         |            6.83 |                 4 |
| 2005 | Bank_Liquid_Reserves_to_Assets |            9.86 |                 6 |
| 2005 | Current_Account_Balance        |           -0.29 |                10 |
| 2005 | Debt_Service_PPG_IMF           |           11.28 |                 5 |
| 2005 | Domestic_Credit_Private_Sector |          113.03 |                 9 |
| 2005 | External_Debt                  |           23.44 |                 5 |
| 2005 | Foreign_Reserves               | 231761213162.61 |                10 |
| 2005 | GDP_Growth                     |            4.57 |                10 |
| 2005 | GDP_Per_Capita_Growth          |            3.69 |                10 |
| 2005 | Government_Debt                |           58.29 |                 4 |
| 2005 | Government_Expense             |           24.24 |                 7 |
| 2005 | Inflation                      |            3.48 |                10 |
| 2005 | Interest_Payments_Revenue      |            9.76 |                 7 |
| 2005 | Non_Performing_Loans           |            3.79 |                 4 |
| 2005 | Official_Exchange_Rate         |          987.97 |                10 |
| 2005 | Real_Interest_Rate             |            7.42 |                 9 |
| 2005 | Reserves_Months_Imports        |            5.61 |                10 |
| 2005 | Short_Term_Debt                |           37.14 |                 5 |
| 2005 | Tax_Revenue                    |           16.15 |                 7 |
| 2005 | Unemployment                   |            8.37 |                10 |
| 2006 | Bank_Capital_to_Assets         |            7.54 |                 3 |
| 2006 | Bank_Liquid_Reserves_to_Assets |           10.66 |                 6 |
| 2006 | Current_Account_Balance        |            0.15 |                10 |
| 2006 | Debt_Service_PPG_IMF           |            8.88 |                 5 |
| 2006 | Domestic_Credit_Private_Sector |          117.64 |                 9 |
| 2006 | External_Debt                  |           21.03 |                 5 |
| 2006 | Foreign_Reserves               |  275978809216.2 |                10 |
| 2006 | GDP_Growth                     |             4.9 |                10 |
| 2006 | GDP_Per_Capita_Growth          |               4 |                10 |
| 2006 | Government_Debt                |           57.12 |                 4 |
| 2006 | Government_Expense             |           23.98 |                 7 |
| 2006 | Inflation                      |             3.9 |                10 |
| 2006 | Interest_Payments_Revenue      |            9.11 |                 7 |
| 2006 | Non_Performing_Loans           |            3.06 |                 3 |
| 2006 | Official_Exchange_Rate         |          934.15 |                10 |
| 2006 | Real_Interest_Rate             |            7.06 |                 9 |
| 2006 | Reserves_Months_Imports        |            5.95 |                10 |
| 2006 | Short_Term_Debt                |           35.56 |                 5 |
| 2006 | Tax_Revenue                    |           16.69 |                 7 |
| 2006 | Unemployment                   |            8.09 |                10 |
| 2007 | Bank_Capital_to_Assets         |            7.53 |                 3 |
| 2007 | Bank_Liquid_Reserves_to_Assets |           11.84 |                 6 |
| 2007 | Current_Account_Balance        |            0.13 |                10 |
| 2007 | Debt_Service_PPG_IMF           |            5.39 |                 5 |
| 2007 | Domestic_Credit_Private_Sector |          120.68 |                 9 |
| 2007 | External_Debt                  |           20.59 |                 5 |
| 2007 | Foreign_Reserves               | 358453286558.45 |                10 |
| 2007 | GDP_Growth                     |            5.29 |                10 |
| 2007 | GDP_Per_Capita_Growth          |            4.35 |                10 |
| 2007 | Government_Debt                |           56.69 |                 4 |
| 2007 | Government_Expense             |           23.75 |                 7 |
| 2007 | Inflation                      |            3.73 |                10 |
| 2007 | Interest_Payments_Revenue      |            8.48 |                 7 |
| 2007 | Non_Performing_Loans           |            2.41 |                 3 |
| 2007 | Official_Exchange_Rate         |          932.01 |                10 |
| 2007 | Real_Interest_Rate             |            6.86 |                 9 |
| 2007 | Reserves_Months_Imports        |             6.8 |                10 |
| 2007 | Short_Term_Debt                |            33.9 |                 5 |
| 2007 | Tax_Revenue                    |           17.02 |                 7 |
| 2007 | Unemployment                   |            7.85 |                10 |
| 2008 | Bank_Capital_to_Assets         |            6.23 |                 6 |
| 2008 | Bank_Liquid_Reserves_to_Assets |           10.17 |                 6 |
| 2008 | Current_Account_Balance        |            -0.6 |                10 |
| 2008 | Debt_Service_PPG_IMF           |            4.78 |                 5 |
| 2008 | Domestic_Credit_Private_Sector |          119.25 |                 9 |
| 2008 | External_Debt                  |           19.89 |                 5 |
| 2008 | Foreign_Reserves               | 406403659563.62 |                10 |
| 2008 | GDP_Growth                     |            3.05 |                10 |
| 2008 | GDP_Per_Capita_Growth          |            2.12 |                10 |
| 2008 | Government_Debt                |           55.69 |                 5 |
| 2008 | Government_Expense             |           24.23 |                 8 |
| 2008 | Inflation                      |            5.58 |                10 |
| 2008 | Interest_Payments_Revenue      |            8.95 |                 8 |
| 2008 | Non_Performing_Loans           |            2.54 |                 6 |
| 2008 | Official_Exchange_Rate         |          986.63 |                10 |
| 2008 | Real_Interest_Rate             |            5.68 |                 9 |
| 2008 | Reserves_Months_Imports        |            5.97 |                10 |
| 2008 | Short_Term_Debt                |           35.46 |                 5 |
| 2008 | Tax_Revenue                    |           16.37 |                 8 |
| 2008 | Unemployment                   |            7.74 |                10 |
| 2009 | Bank_Capital_to_Assets         |            7.26 |                 6 |
| 2009 | Bank_Liquid_Reserves_to_Assets |           12.27 |                 6 |
| 2009 | Current_Account_Balance        |           -0.18 |                10 |
| 2009 | Debt_Service_PPG_IMF           |            4.32 |                 5 |
| 2009 | Domestic_Credit_Private_Sector |          113.09 |                10 |
| 2009 | External_Debt                  |           21.17 |                 5 |
| 2009 | Foreign_Reserves               | 483783281293.27 |                10 |
| 2009 | GDP_Growth                     |            0.35 |                10 |
| 2009 | GDP_Per_Capita_Growth          |           -0.53 |                10 |
| 2009 | Government_Debt                |           61.59 |                 5 |
| 2009 | Government_Expense             |           25.66 |                 8 |
| 2009 | Inflation                      |             2.9 |                10 |
| 2009 | Interest_Payments_Revenue      |            9.45 |                 8 |
| 2009 | Non_Performing_Loans           |            3.92 |                 6 |
| 2009 | Official_Exchange_Rate         |         1055.29 |                10 |
| 2009 | Real_Interest_Rate             |            6.45 |                 9 |
| 2009 | Reserves_Months_Imports        |            8.46 |                10 |
| 2009 | Short_Term_Debt                |           30.58 |                 5 |
| 2009 | Tax_Revenue                    |           14.82 |                 8 |
| 2009 | Unemployment                   |            8.69 |                10 |
| 2010 | Bank_Capital_to_Assets         |            7.19 |                 6 |
| 2010 | Bank_Liquid_Reserves_to_Assets |           12.07 |                 6 |
| 2010 | Current_Account_Balance        |           -0.41 |                10 |
| 2010 | Debt_Service_PPG_IMF           |            3.59 |                 5 |
| 2010 | Domestic_Credit_Private_Sector |          111.49 |                10 |
| 2010 | External_Debt                  |           20.24 |                 5 |
| 2010 | Foreign_Reserves               | 559256049286.77 |                10 |
| 2010 | GDP_Growth                     |            5.13 |                10 |
| 2010 | GDP_Per_Capita_Growth          |            4.27 |                10 |
| 2010 | Government_Debt                |           71.43 |                 5 |
| 2010 | Government_Expense             |           27.32 |                 8 |
| 2010 | Inflation                      |            3.68 |                10 |
| 2010 | Interest_Payments_Revenue      |           11.09 |                 8 |
| 2010 | Non_Performing_Loans           |            3.16 |                 8 |
| 2010 | Official_Exchange_Rate         |          924.33 |                10 |
| 2010 | Real_Interest_Rate             |            4.29 |                 9 |
| 2010 | Reserves_Months_Imports        |            7.35 |                10 |
| 2010 | Short_Term_Debt                |           33.32 |                 5 |
| 2010 | Tax_Revenue                    |           15.33 |                 8 |
| 2010 | Unemployment                   |            8.58 |                10 |
| 2011 | Bank_Capital_to_Assets         |            7.04 |                 7 |
| 2011 | Bank_Liquid_Reserves_to_Assets |           13.06 |                 6 |
| 2011 | Current_Account_Balance        |           -0.62 |                10 |
| 2011 | Debt_Service_PPG_IMF           |             3.3 |                 5 |
| 2011 | Domestic_Credit_Private_Sector |          108.66 |                10 |
| 2011 | External_Debt                  |           20.25 |                 5 |
| 2011 | Foreign_Reserves               | 628796632598.05 |                10 |
| 2011 | GDP_Growth                     |            3.64 |                10 |
| 2011 | GDP_Per_Capita_Growth          |               3 |                10 |
| 2011 | Government_Debt                |           74.75 |                 5 |
| 2011 | Government_Expense             |           26.85 |                 8 |
| 2011 | Inflation                      |            4.36 |                10 |
| 2011 | Interest_Payments_Revenue      |           11.95 |                 8 |
| 2011 | Non_Performing_Loans           |            2.88 |                 9 |
| 2011 | Official_Exchange_Rate         |          891.56 |                10 |
| 2011 | Real_Interest_Rate             |            4.94 |                 9 |
| 2011 | Reserves_Months_Imports        |            6.75 |                10 |
| 2011 | Short_Term_Debt                |           31.32 |                 5 |
| 2011 | Tax_Revenue                    |           15.67 |                 8 |
| 2011 | Unemployment                   |            8.23 |                10 |
| 2012 | Bank_Capital_to_Assets         |            7.28 |                 7 |
| 2012 | Bank_Liquid_Reserves_to_Assets |           12.13 |                 6 |
| 2012 | Current_Account_Balance        |           -1.56 |                10 |
| 2012 | Debt_Service_PPG_IMF           |            3.13 |                 5 |
| 2012 | Domestic_Credit_Private_Sector |          109.62 |                10 |
| 2012 | External_Debt                  |           23.32 |                 5 |
| 2012 | Foreign_Reserves               | 648209042252.55 |                10 |
| 2012 | GDP_Growth                     |            3.35 |                10 |
| 2012 | GDP_Per_Capita_Growth          |            2.43 |                10 |
| 2012 | Government_Debt                |           78.01 |                 5 |
| 2012 | Government_Expense             |           26.71 |                 8 |
| 2012 | Inflation                      |            3.59 |                10 |
| 2012 | Interest_Payments_Revenue      |           11.67 |                 8 |
| 2012 | Non_Performing_Loans           |            2.73 |                 9 |
| 2012 | Official_Exchange_Rate         |          953.97 |                10 |
| 2012 | Real_Interest_Rate             |            5.76 |                 9 |
| 2012 | Reserves_Months_Imports        |            6.74 |                10 |
| 2012 | Short_Term_Debt                |           34.88 |                 5 |
| 2012 | Tax_Revenue                    |           15.79 |                 8 |
| 2012 | Unemployment                   |               8 |                10 |
| 2013 | Bank_Capital_to_Assets         |            7.14 |                 8 |
| 2013 | Bank_Liquid_Reserves_to_Assets |           12.45 |                 6 |
| 2013 | Current_Account_Balance        |           -1.56 |                10 |
| 2013 | Debt_Service_PPG_IMF           |             4.5 |                 5 |
| 2013 | Domestic_Credit_Private_Sector |          111.08 |                10 |
| 2013 | External_Debt                  |           24.89 |                 5 |
| 2013 | Foreign_Reserves               | 677185487654.31 |                10 |
| 2013 | GDP_Growth                     |            3.41 |                10 |
| 2013 | GDP_Per_Capita_Growth          |            2.48 |                10 |
| 2013 | Government_Debt                |            76.3 |                 5 |
| 2013 | Government_Expense             |           26.33 |                 8 |
| 2013 | Inflation                      |            3.91 |                10 |
| 2013 | Interest_Payments_Revenue      |            11.4 |                 8 |
| 2013 | Non_Performing_Loans           |            2.47 |                 9 |
| 2013 | Official_Exchange_Rate         |         1063.89 |                10 |
| 2013 | Real_Interest_Rate             |            4.73 |                 9 |
| 2013 | Reserves_Months_Imports        |            6.69 |                10 |
| 2013 | Short_Term_Debt                |            37.5 |                 5 |
| 2013 | Tax_Revenue                    |           16.02 |                 8 |
| 2013 | Unemployment                   |            7.84 |                10 |
| 2014 | Bank_Capital_to_Assets         |            6.96 |                 9 |
| 2014 | Bank_Liquid_Reserves_to_Assets |           14.32 |                 6 |
| 2014 | Current_Account_Balance        |           -1.37 |                10 |
| 2014 | Debt_Service_PPG_IMF           |            5.32 |                 5 |
| 2014 | Domestic_Credit_Private_Sector |          110.68 |                10 |
| 2014 | External_Debt                  |           27.32 |                 5 |
| 2014 | Foreign_Reserves               |  681665373504.6 |                10 |
| 2014 | GDP_Growth                     |            3.32 |                10 |
| 2014 | GDP_Per_Capita_Growth          |             2.4 |                10 |
| 2014 | Government_Debt                |           79.02 |                 5 |
| 2014 | Government_Expense             |           26.08 |                 8 |
| 2014 | Inflation                      |            3.67 |                10 |
| 2014 | Interest_Payments_Revenue      |           11.87 |                 8 |
| 2014 | Non_Performing_Loans           |            2.15 |                 9 |
| 2014 | Official_Exchange_Rate         |          1205.5 |                10 |
| 2014 | Real_Interest_Rate             |            5.37 |                 9 |
| 2014 | Reserves_Months_Imports        |            6.71 |                10 |
| 2014 | Short_Term_Debt                |           40.32 |                 5 |
| 2014 | Tax_Revenue                    |           15.86 |                 8 |
| 2014 | Unemployment                   |            7.52 |                10 |
| 2015 | Bank_Capital_to_Assets         |            7.14 |                 9 |
| 2015 | Bank_Liquid_Reserves_to_Assets |           14.49 |                 6 |
| 2015 | Current_Account_Balance        |           -0.86 |                10 |
| 2015 | Debt_Service_PPG_IMF           |            8.12 |                 5 |
| 2015 | Domestic_Credit_Private_Sector |          112.01 |                10 |
| 2015 | External_Debt                  |           28.07 |                 5 |
| 2015 | Foreign_Reserves               | 625092587105.81 |                10 |
| 2015 | GDP_Growth                     |            2.83 |                10 |
| 2015 | GDP_Per_Capita_Growth          |            1.87 |                10 |
| 2015 | Government_Debt                |           76.61 |                 6 |
| 2015 | Government_Expense             |           26.76 |                 8 |
| 2015 | Inflation                      |            2.96 |                10 |
| 2015 | Interest_Payments_Revenue      |           13.33 |                 8 |
| 2015 | Non_Performing_Loans           |            2.31 |                 9 |
| 2015 | Official_Exchange_Rate         |         1360.08 |                10 |
| 2015 | Real_Interest_Rate             |            8.16 |                 8 |
| 2015 | Reserves_Months_Imports        |            7.46 |                10 |
| 2015 | Short_Term_Debt                |           35.78 |                 5 |
| 2015 | Tax_Revenue                    |           16.04 |                 8 |
| 2015 | Unemployment                   |            7.54 |                10 |
| 2016 | Bank_Capital_to_Assets         |            7.45 |                 9 |
| 2016 | Bank_Liquid_Reserves_to_Assets |           14.83 |                 7 |
| 2016 | Current_Account_Balance        |           -0.33 |                10 |
| 2016 | Debt_Service_PPG_IMF           |            6.33 |                 5 |
| 2016 | Domestic_Credit_Private_Sector |          111.38 |                10 |
| 2016 | External_Debt                  |           28.89 |                 5 |
| 2016 | Foreign_Reserves               | 598179170255.87 |                10 |
| 2016 | GDP_Growth                     |            2.72 |                10 |
| 2016 | GDP_Per_Capita_Growth          |            1.85 |                10 |
| 2016 | Government_Debt                |           80.49 |                 6 |
| 2016 | Government_Expense             |           26.36 |                 8 |
| 2016 | Inflation                      |            2.97 |                10 |
| 2016 | Interest_Payments_Revenue      |           12.37 |                 8 |
| 2016 | Non_Performing_Loans           |            2.78 |                 9 |
| 2016 | Official_Exchange_Rate         |         1351.31 |                10 |
| 2016 | Real_Interest_Rate             |            8.92 |                 8 |
| 2016 | Reserves_Months_Imports        |            7.78 |                10 |
| 2016 | Short_Term_Debt                |           35.71 |                 5 |
| 2016 | Tax_Revenue                    |            16.1 |                 8 |
| 2016 | Unemployment                   |            7.73 |                10 |
| 2017 | Bank_Capital_to_Assets         |            7.93 |                 9 |
| 2017 | Bank_Liquid_Reserves_to_Assets |           15.42 |                 7 |
| 2017 | Current_Account_Balance        |           -0.13 |                10 |
| 2017 | Debt_Service_PPG_IMF           |            5.72 |                 5 |
| 2017 | Domestic_Credit_Private_Sector |          112.35 |                10 |
| 2017 | External_Debt                  |           28.68 |                 5 |
| 2017 | Foreign_Reserves               | 633510984547.65 |                10 |
| 2017 | GDP_Growth                     |            3.34 |                10 |
| 2017 | GDP_Per_Capita_Growth          |            2.59 |                10 |
| 2017 | Government_Debt                |           82.99 |                 6 |
| 2017 | Government_Expense             |           26.26 |                 8 |
| 2017 | Inflation                      |             2.6 |                10 |
| 2017 | Interest_Payments_Revenue      |           12.42 |                 8 |
| 2017 | Non_Performing_Loans           |            2.71 |                 9 |
| 2017 | Official_Exchange_Rate         |         1358.54 |                10 |
| 2017 | Real_Interest_Rate             |             7.9 |                 8 |
| 2017 | Reserves_Months_Imports        |            7.38 |                10 |
| 2017 | Short_Term_Debt                |            37.2 |                 5 |
| 2017 | Tax_Revenue                    |           16.24 |                 8 |
| 2017 | Unemployment                   |            7.68 |                10 |
| 2018 | Bank_Capital_to_Assets         |             7.8 |                 9 |
| 2018 | Bank_Liquid_Reserves_to_Assets |           14.36 |                 7 |
| 2018 | Current_Account_Balance        |           -0.76 |                10 |
| 2018 | Debt_Service_PPG_IMF           |            7.59 |                 5 |
| 2018 | Domestic_Credit_Private_Sector |          110.75 |                10 |
| 2018 | External_Debt                  |           29.33 |                 5 |
| 2018 | Foreign_Reserves               | 625936465217.85 |                10 |
| 2018 | GDP_Growth                     |            3.11 |                10 |
| 2018 | GDP_Per_Capita_Growth          |            2.32 |                10 |
| 2018 | Government_Debt                |           83.65 |                 6 |
| 2018 | Government_Expense             |           26.31 |                 8 |
| 2018 | Inflation                      |            2.68 |                10 |
| 2018 | Interest_Payments_Revenue      |           12.21 |                 8 |
| 2018 | Non_Performing_Loans           |            2.65 |                 9 |
| 2018 | Official_Exchange_Rate         |         1444.32 |                10 |
| 2018 | Real_Interest_Rate             |            8.22 |                 7 |
| 2018 | Reserves_Months_Imports        |            6.44 |                10 |
| 2018 | Short_Term_Debt                |           42.96 |                 5 |
| 2018 | Tax_Revenue                    |           16.26 |                 8 |
| 2018 | Unemployment                   |            7.48 |                10 |
| 2019 | Bank_Capital_to_Assets         |            8.09 |                 9 |
| 2019 | Bank_Liquid_Reserves_to_Assets |           13.99 |                 7 |
| 2019 | Current_Account_Balance        |           -0.25 |                10 |
| 2019 | Debt_Service_PPG_IMF           |            7.13 |                 5 |
| 2019 | Domestic_Credit_Private_Sector |          113.13 |                10 |
| 2019 | External_Debt                  |           30.62 |                 5 |
| 2019 | Foreign_Reserves               | 652222890973.04 |                10 |
| 2019 | GDP_Growth                     |            2.31 |                10 |
| 2019 | GDP_Per_Capita_Growth          |            1.58 |                10 |
| 2019 | Government_Debt                |           95.27 |                 5 |
| 2019 | Government_Expense             |           27.81 |                 7 |
| 2019 | Inflation                      |            2.46 |                10 |
| 2019 | Interest_Payments_Revenue      |            9.71 |                 7 |
| 2019 | Non_Performing_Loans           |            2.66 |                 9 |
| 2019 | Official_Exchange_Rate         |         1435.65 |                10 |
| 2019 | Real_Interest_Rate             |            8.69 |                 7 |
| 2019 | Reserves_Months_Imports        |             6.8 |                10 |
| 2019 | Short_Term_Debt                |           39.62 |                 5 |
| 2019 | Tax_Revenue                    |           16.71 |                 7 |
| 2019 | Unemployment                   |             7.3 |                10 |
| 2020 | Bank_Capital_to_Assets         |            7.71 |                 9 |
| 2020 | Bank_Liquid_Reserves_to_Assets |           17.26 |                 7 |
| 2020 | Current_Account_Balance        |            0.79 |                10 |
| 2020 | Debt_Service_PPG_IMF           |            8.88 |                 5 |
| 2020 | Domestic_Credit_Private_Sector |          121.42 |                10 |
| 2020 | External_Debt                  |           33.69 |                 5 |
| 2020 | Foreign_Reserves               | 700419288507.55 |                10 |
| 2020 | GDP_Growth                     |           -3.56 |                10 |
| 2020 | GDP_Per_Capita_Growth          |           -4.13 |                10 |
| 2020 | Government_Debt                |          112.54 |                 5 |
| 2020 | Government_Expense             |           33.91 |                 7 |
| 2020 | Inflation                      |            2.06 |                10 |
| 2020 | Interest_Payments_Revenue      |             9.5 |                 7 |
| 2020 | Non_Performing_Loans           |            2.64 |                 9 |
| 2020 | Official_Exchange_Rate         |         1479.57 |                10 |
| 2020 | Real_Interest_Rate             |            7.25 |                 6 |
| 2020 | Reserves_Months_Imports        |            8.45 |                10 |
| 2020 | Short_Term_Debt                |           34.78 |                 5 |
| 2020 | Tax_Revenue                    |           16.04 |                 7 |
| 2020 | Unemployment                   |            8.56 |                10 |
| 2021 | Bank_Capital_to_Assets         |            7.82 |                 9 |
| 2021 | Bank_Liquid_Reserves_to_Assets |           20.35 |                 7 |
| 2021 | Current_Account_Balance        |            1.11 |                10 |
| 2021 | Debt_Service_PPG_IMF           |            6.49 |                 5 |
| 2021 | Domestic_Credit_Private_Sector |          117.38 |                10 |
| 2021 | External_Debt                  |           29.48 |                 5 |
| 2021 | Foreign_Reserves               | 730082758453.81 |                10 |
| 2021 | GDP_Growth                     |            5.58 |                10 |
| 2021 | GDP_Per_Capita_Growth          |            5.17 |                10 |
| 2021 | Government_Debt                |           106.2 |                 5 |
| 2021 | Government_Expense             |           32.05 |                 7 |
| 2021 | Inflation                      |            3.35 |                10 |
| 2021 | Interest_Payments_Revenue      |            9.84 |                 7 |
| 2021 | Non_Performing_Loans           |            2.37 |                 9 |
| 2021 | Official_Exchange_Rate         |         1452.23 |                10 |
| 2021 | Real_Interest_Rate             |            2.88 |                 6 |
| 2021 | Reserves_Months_Imports        |            6.85 |                10 |
| 2021 | Short_Term_Debt                |           35.05 |                 5 |
| 2021 | Tax_Revenue                    |           17.11 |                 7 |
| 2021 | Unemployment                   |            8.36 |                10 |
| 2022 | Bank_Capital_to_Assets         |            7.71 |                 9 |
| 2022 | Bank_Liquid_Reserves_to_Assets |           18.25 |                 7 |
| 2022 | Current_Account_Balance        |           -0.11 |                10 |
| 2022 | Debt_Service_PPG_IMF           |            6.74 |                 5 |
| 2022 | Domestic_Credit_Private_Sector |          113.19 |                10 |
| 2022 | External_Debt                  |           27.57 |                 5 |
| 2022 | Foreign_Reserves               |  685782952343.8 |                10 |
| 2022 | GDP_Growth                     |            3.62 |                10 |
| 2022 | GDP_Per_Capita_Growth          |            3.03 |                10 |
| 2022 | Government_Debt                |           92.83 |                 5 |
| 2022 | Government_Expense             |           27.86 |                 8 |
| 2022 | Inflation                      |            6.11 |                10 |
| 2022 | Interest_Payments_Revenue      |           15.51 |                 7 |
| 2022 | Non_Performing_Loans           |            2.02 |                10 |
| 2022 | Official_Exchange_Rate         |         1509.24 |                10 |
| 2022 | Real_Interest_Rate             |            7.75 |                 5 |
| 2022 | Reserves_Months_Imports        |             5.5 |                10 |
| 2022 | Short_Term_Debt                |           37.52 |                 5 |
| 2022 | Tax_Revenue                    |           16.15 |                 8 |
| 2022 | Unemployment                   |            7.27 |                10 |
| 2023 | Bank_Capital_to_Assets         |            8.27 |                 8 |
| 2023 | Bank_Liquid_Reserves_to_Assets |           17.47 |                 7 |
| 2023 | Current_Account_Balance        |           -0.02 |                10 |
| 2023 | Debt_Service_PPG_IMF           |            5.95 |                 5 |
| 2023 | Domestic_Credit_Private_Sector |           112.7 |                10 |
| 2023 | External_Debt                  |           27.07 |                 5 |
| 2023 | Foreign_Reserves               | 727158974243.11 |                10 |
| 2023 | GDP_Growth                     |            2.84 |                10 |
| 2023 | GDP_Per_Capita_Growth          |            2.06 |                10 |
| 2023 | Government_Debt                |          103.33 |                 4 |
| 2023 | Government_Expense             |            32.7 |                 3 |
| 2023 | Inflation                      |            4.59 |                10 |
| 2023 | Interest_Payments_Revenue      |           15.45 |                 5 |
| 2023 | Non_Performing_Loans           |            2.08 |                 9 |
| 2023 | Official_Exchange_Rate         |         1549.47 |                10 |
| 2023 | Real_Interest_Rate             |            13.8 |                 4 |
| 2023 | Reserves_Months_Imports        |            5.97 |                10 |
| 2023 | Short_Term_Debt                |           36.45 |                 5 |
| 2023 | Tax_Revenue                    |           15.88 |                 6 |
| 2023 | Unemployment                   |            6.92 |                10 |
| 2024 | Bank_Capital_to_Assets         |            8.23 |                 8 |
| 2024 | Bank_Liquid_Reserves_to_Assets |           15.91 |                 7 |
| 2024 | Current_Account_Balance        |           -0.15 |                10 |
| 2024 | Debt_Service_PPG_IMF           |             7.3 |                 5 |
| 2024 | Domestic_Credit_Private_Sector |           118.1 |                 9 |
| 2024 | External_Debt                  |           27.29 |                 5 |
| 2024 | Foreign_Reserves               | 740358361452.95 |                10 |
| 2024 | GDP_Growth                     |            2.56 |                10 |
| 2024 | GDP_Per_Capita_Growth          |            1.83 |                10 |
| 2024 | Government_Debt                |          102.79 |                 4 |
| 2024 | Government_Expense             |            NULL |                 0 |
| 2024 | Inflation                      |            3.05 |                10 |
| 2024 | Interest_Payments_Revenue      |           15.87 |                 5 |
| 2024 | Non_Performing_Loans           |            1.99 |                 9 |
| 2024 | Official_Exchange_Rate         |         1612.56 |                10 |
| 2024 | Real_Interest_Rate             |           13.78 |                 4 |
| 2024 | Reserves_Months_Imports        |            5.75 |                10 |
| 2024 | Short_Term_Debt                |           39.69 |                 5 |
| 2024 | Tax_Revenue                    |           16.14 |                 6 |
| 2024 | Unemployment                   |            6.94 |                10 |
| 2025 | Bank_Capital_to_Assets         |            8.25 |                 7 |
| 2025 | Bank_Liquid_Reserves_to_Assets |           13.97 |                 7 |
| 2025 | Current_Account_Balance        |           -0.06 |                10 |
| 2025 | Debt_Service_PPG_IMF           |            6.53 |                 5 |
| 2025 | Domestic_Credit_Private_Sector |           113.2 |                 6 |
| 2025 | External_Debt                  |           28.32 |                 5 |
| 2025 | Foreign_Reserves               |  865593713016.9 |                10 |
| 2025 | GDP_Growth                     |            2.74 |                10 |
| 2025 | GDP_Per_Capita_Growth          |            2.24 |                10 |
| 2025 | Government_Debt                |            NULL |                 0 |
| 2025 | Government_Expense             |            NULL |                 0 |
| 2025 | Inflation                      |            2.74 |                 9 |
| 2025 | Interest_Payments_Revenue      |            NULL |                 0 |
| 2025 | Non_Performing_Loans           |            1.81 |                 7 |
| 2025 | Official_Exchange_Rate         |         1674.95 |                10 |
| 2025 | Real_Interest_Rate             |           17.04 |                 3 |
| 2025 | Reserves_Months_Imports        |            6.28 |                10 |
| 2025 | Short_Term_Debt                |            NULL |                 0 |
| 2025 | Tax_Revenue                    |            NULL |                 0 |
| 2025 | Unemployment                   |            6.96 |                10 |
+------+--------------------------------+-----------------+-------------------+
520 rows in set (0.03 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_GDP_Growth,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Code = 'NY.GDP.MKTP.KD.ZG'
    -> GROUP BY Country_Name
    -> ORDER BY Average_GDP_Growth DESC
    -> LIMIT 5;
+--------------+--------------------+-----------------+
| Country_Name | Average_GDP_Growth | Available_Years |
+--------------+--------------------+-----------------+
| China        |               8.07 |              26 |
| India        |               6.25 |              26 |
| Indonesia    |                4.9 |              26 |
| Australia    |               2.73 |              26 |
| Brazil       |               2.38 |              26 |
+--------------+--------------------+-----------------+
5 rows in set (0.03 sec)

mysql> SELECT DISTINCT Indicator_Code, Indicator_Name
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'GDP_Growth';
+-------------------+----------------+
| Indicator_Code    | Indicator_Name |
+-------------------+----------------+
| NY.GDP.MKTP.KD.ZG | GDP_Growth     |
+-------------------+----------------+
1 row in set (0.03 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Inflation,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Inflation'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Inflation DESC;
+----------------+-------------------+-----------------+
| Country_Name   | Average_Inflation | Available_Years |
+----------------+-------------------+-----------------+
| Brazil         |              6.23 |              26 |
| India          |              5.95 |              26 |
| Indonesia      |              5.67 |              26 |
| South Africa   |              5.17 |              26 |
| Australia      |              2.87 |              26 |
| United States  |              2.58 |              25 |
| United Kingdom |              2.52 |              26 |
| China          |              1.94 |              26 |
| Germany        |              1.91 |              26 |
| Japan          |              0.52 |              26 |
+----------------+-------------------+-----------------+
10 rows in set (0.03 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Unemployment,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Unemployment'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Unemployment DESC;
+----------------+----------------------+-----------------+
| Country_Name   | Average_Unemployment | Available_Years |
+----------------+----------------------+-----------------+
| South Africa   |                26.04 |              26 |
| Brazil         |                 9.68 |              26 |
| India          |                 7.04 |              26 |
| Germany        |                 6.11 |              26 |
| United States  |                 5.64 |              26 |
| United Kingdom |                 5.44 |              26 |
| Australia      |                 5.26 |              26 |
| Indonesia      |                  5.2 |              26 |
| China          |                 4.49 |              26 |
| Japan          |                 3.78 |              26 |
+----------------+----------------------+-----------------+
10 rows in set (0.04 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Government_Debt,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Government_Debt'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Government_Debt DESC;
+----------------+-------------------------+-----------------+
| Country_Name   | Average_Government_Debt | Available_Years |
+----------------+-------------------------+-----------------+
| United Kingdom |                  128.46 |              25 |
| United States  |                    83.9 |              25 |
| Brazil         |                   75.18 |              15 |
| South Africa   |                   64.93 |              11 |
| India          |                   54.69 |              19 |
| Australia      |                   38.19 |              23 |
| Indonesia      |                   31.54 |               4 |
| China          |                    NULL |               0 |
| Germany        |                    NULL |               0 |
| Japan          |                    NULL |               0 |
+----------------+-------------------------+-----------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_NPL,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Non_Performing_Loans'
    -> GROUP BY Country_Name
    -> ORDER BY Average_NPL DESC;
+----------------+-------------+-----------------+
| Country_Name   | Average_NPL | Available_Years |
+----------------+-------------+-----------------+
| India          |        5.42 |              17 |
| South Africa   |        4.16 |              17 |
| Brazil         |        2.98 |              21 |
| Indonesia      |        2.66 |              21 |
| United States  |        1.87 |              17 |
| United Kingdom |        1.81 |              19 |
| Japan          |        1.62 |              13 |
| Germany        |        1.61 |               4 |
| China          |         1.5 |              15 |
| Australia      |        1.14 |              20 |
+----------------+-------------+-----------------+
10 rows in set (0.03 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 4) AS Average_Exchange_Rate,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Official_Exchange_Rate'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Exchange_Rate DESC;
+----------------+-----------------------+-----------------+
| Country_Name   | Average_Exchange_Rate | Available_Years |
+----------------+-----------------------+-----------------+
| Indonesia      |            11651.9726 |              26 |
| Japan          |               112.381 |              26 |
| India          |               59.0805 |              26 |
| South Africa   |               11.1947 |              26 |
| China          |                7.1361 |              26 |
| Brazil         |                3.1799 |              26 |
| Australia      |                1.3629 |              26 |
| United States  |                     1 |              26 |
| Germany        |                0.8563 |              26 |
| United Kingdom |                0.6724 |              26 |
+----------------+-----------------------+-----------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Reserve_Months,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Reserves_Months_Imports'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Reserve_Months ASC;
+----------------+------------------------+-----------------+
| Country_Name   | Average_Reserve_Months | Available_Years |
+----------------+------------------------+-----------------+
| United Kingdom |                    1.2 |              26 |
| United States  |                   1.53 |              26 |
| Germany        |                   1.64 |              26 |
| Australia      |                   1.81 |              26 |
| South Africa   |                   4.33 |              26 |
| Indonesia      |                   5.92 |              26 |
| India          |                   8.42 |              26 |
| Brazil         |                   9.89 |              26 |
| Japan          |                  14.89 |              26 |
| China          |                  15.47 |              26 |
+----------------+------------------------+-----------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Real_Interest_Rate,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Real_Interest_Rate'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Real_Interest_Rate DESC;
+----------------+----------------------------+-----------------+
| Country_Name   | Average_Real_Interest_Rate | Available_Years |
+----------------+----------------------------+-----------------+
| Brazil         |                      34.92 |              26 |
| Indonesia      |                       5.07 |              26 |
| India          |                       4.89 |              23 |
| South Africa   |                        4.5 |              26 |
| Australia      |                       3.69 |              20 |
| United States  |                       2.66 |              22 |
| China          |                       2.24 |              25 |
| Japan          |                       2.24 |              18 |
| United Kingdom |                       0.88 |              15 |
| Germany        |                       NULL |               0 |
+----------------+----------------------------+-----------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Current_Account,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Current_Account_Balance'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Current_Account ASC;
+----------------+-------------------------+-----------------+
| Country_Name   | Average_Current_Account | Available_Years |
+----------------+-------------------------+-----------------+
| United States  |                   -3.37 |              26 |
| Australia      |                   -3.29 |              26 |
| United Kingdom |                   -3.01 |              26 |
| Brazil         |                   -2.13 |              26 |
| South Africa   |                   -1.98 |              26 |
| India          |                   -1.23 |              26 |
| Indonesia      |                    0.21 |              26 |
| Japan          |                    3.04 |              26 |
| China          |                    3.09 |              26 |
| Germany        |                    5.37 |              26 |
+----------------+-------------------------+-----------------+
10 rows in set (0.03 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_GDP_Growth,
    ->     ROUND(STDDEV_POP(Value), 2) AS GDP_Growth_Volatility,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'GDP_Growth'
    -> GROUP BY Country_Name
    -> ORDER BY GDP_Growth_Volatility DESC;
+----------------+--------------------+-----------------------+-----------------+
| Country_Name   | Average_GDP_Growth | GDP_Growth_Volatility | Available_Years |
+----------------+--------------------+-----------------------+-----------------+
| United Kingdom |               1.67 |                  3.17 |              26 |
| India          |               6.25 |                  2.93 |              26 |
| Brazil         |               2.38 |                  2.72 |              26 |
| China          |               8.07 |                  2.68 |              26 |
| South Africa   |               2.18 |                  2.42 |              26 |
| Germany        |               1.08 |                  2.22 |              26 |
| Japan          |               0.78 |                  2.07 |              26 |
| United States  |               2.22 |                   1.7 |              26 |
| Indonesia      |                4.9 |                  1.54 |              26 |
| Australia      |               2.73 |                  1.01 |              26 |
+----------------+--------------------+-----------------------+-----------------+
10 rows in set (0.04 sec)

mysql> SELECT
    ->     Year,
    ->     ROUND(AVG(Value), 2) AS Average_Inflation,
    ->     COUNT(Value) AS Available_Countries
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Inflation'
    -> GROUP BY Year
    -> ORDER BY Average_Inflation DESC
    -> LIMIT 10;
+------+-------------------+---------------------+
| Year | Average_Inflation | Available_Countries |
+------+-------------------+---------------------+
| 2022 |              6.11 |                  10 |
| 2008 |              5.58 |                  10 |
| 2023 |              4.59 |                  10 |
| 2011 |              4.36 |                  10 |
| 2002 |                 4 |                  10 |
| 2003 |              3.92 |                  10 |
| 2013 |              3.91 |                  10 |
| 2006 |               3.9 |                  10 |
| 2001 |              3.86 |                  10 |
| 2007 |              3.73 |                  10 |
+------+-------------------+---------------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Year,
    ->     ROUND(AVG(Value), 2) AS Average_GDP_Growth,
    ->     COUNT(Value) AS Available_Countries
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'GDP_Growth'
    -> GROUP BY Year
    -> ORDER BY Average_GDP_Growth ASC
    -> LIMIT 10;
+------+--------------------+---------------------+
| Year | Average_GDP_Growth | Available_Countries |
+------+--------------------+---------------------+
| 2020 |              -3.56 |                  10 |
| 2009 |               0.35 |                  10 |
| 2019 |               2.31 |                  10 |
| 2024 |               2.56 |                  10 |
| 2016 |               2.72 |                  10 |
| 2025 |               2.74 |                  10 |
| 2001 |               2.82 |                  10 |
| 2015 |               2.83 |                  10 |
| 2023 |               2.84 |                  10 |
| 2008 |               3.05 |                  10 |
+------+--------------------+---------------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Interest_Payments,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Interest_Payments_Revenue'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Interest_Payments DESC;
+----------------+---------------------------+-----------------+
| Country_Name   | Average_Interest_Payments | Available_Years |
+----------------+---------------------------+-----------------+
| Brazil         |                     30.81 |              15 |
| India          |                      28.7 |              20 |
| Indonesia      |                     15.82 |               5 |
| South Africa   |                     12.46 |              25 |
| United States  |                     11.81 |              25 |
| United Kingdom |                      7.52 |              25 |
| Germany        |                         4 |              25 |
| China          |                      3.31 |              17 |
| Australia      |                      2.99 |              23 |
| Japan          |                      NULL |               0 |
+----------------+---------------------------+-----------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Tax_Revenue,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Tax_Revenue'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Tax_Revenue DESC;
+----------------+---------------------+-----------------+
| Country_Name   | Average_Tax_Revenue | Available_Years |
+----------------+---------------------+-----------------+
| United Kingdom |               25.43 |              25 |
| South Africa   |               23.68 |              25 |
| Australia      |               22.87 |              23 |
| Brazil         |               14.05 |              15 |
| Indonesia      |               12.08 |               6 |
| Germany        |               11.43 |              25 |
| United States  |               10.53 |              25 |
| India          |               10.14 |              20 |
| China          |                8.96 |              20 |
| Japan          |                NULL |               0 |
+----------------+---------------------+-----------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Bank_Capital,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Bank_Capital_to_Assets'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Bank_Capital ASC;
+----------------+----------------------+-----------------+
| Country_Name   | Average_Bank_Capital | Available_Years |
+----------------+----------------------+-----------------+
| Japan          |                 4.78 |              10 |
| United Kingdom |                 5.11 |              19 |
| Australia      |                 5.31 |              20 |
| India          |                 7.04 |              17 |
| China          |                 7.27 |               8 |
| Germany        |                 7.29 |               4 |
| South Africa   |                 7.37 |              17 |
| United States  |                 8.99 |              17 |
| Brazil         |                 9.44 |              21 |
| Indonesia      |                10.81 |              21 |
+----------------+----------------------+-----------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Bank_Liquidity,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Bank_Liquid_Reserves_to_Assets'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Bank_Liquidity ASC;
+----------------+------------------------+-----------------+
| Country_Name   | Average_Bank_Liquidity | Available_Years |
+----------------+------------------------+-----------------+
| China          |                   NULL |               0 |
| Germany        |                   NULL |               0 |
| United Kingdom |                   NULL |               0 |
| Australia      |                   3.23 |              25 |
| South Africa   |                   3.97 |              25 |
| India          |                   6.92 |              10 |
| United States  |                   9.48 |              25 |
| Japan          |                  17.44 |              25 |
| Brazil         |                  25.73 |              25 |
| Indonesia      |                  27.36 |              25 |
+----------------+------------------------+-----------------+
10 rows in set (0.03 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Private_Credit,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Domestic_Credit_Private_Sector'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Private_Credit DESC;
+----------------+------------------------+-----------------+
| Country_Name   | Average_Private_Credit | Available_Years |
+----------------+------------------------+-----------------+
| United States  |                 187.63 |              26 |
| Japan          |                 172.04 |              26 |
| United Kingdom |                 142.57 |              25 |
| China          |                 138.11 |              25 |
| Australia      |                 121.92 |              26 |
| South Africa   |                 116.52 |              25 |
| Germany        |                  88.94 |              23 |
| Brazil         |                  53.58 |              26 |
| India          |                  41.94 |              26 |
| Indonesia      |                  35.59 |              17 |
+----------------+------------------------+-----------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_External_Debt,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'External_Debt'
    -> GROUP BY Country_Name
    -> ORDER BY Average_External_Debt DESC;
+----------------+-----------------------+-----------------+
| Country_Name   | Average_External_Debt | Available_Years |
+----------------+-----------------------+-----------------+
| Indonesia      |                 41.68 |              26 |
| South Africa   |                 33.87 |              26 |
| Brazil         |                 28.09 |              26 |
| India          |                 19.66 |              26 |
| China          |                  12.9 |              26 |
| Australia      |                  NULL |               0 |
| Germany        |                  NULL |               0 |
| United Kingdom |                  NULL |               0 |
| Japan          |                  NULL |               0 |
| United States  |                  NULL |               0 |
+----------------+-----------------------+-----------------+
10 rows in set (0.03 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 4) AS Average_Exchange_Rate,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Official_Exchange_Rate'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Exchange_Rate DESC;
+----------------+-----------------------+-----------------+
| Country_Name   | Average_Exchange_Rate | Available_Years |
+----------------+-----------------------+-----------------+
| Indonesia      |            11651.9726 |              26 |
| Japan          |               112.381 |              26 |
| India          |               59.0805 |              26 |
| South Africa   |               11.1947 |              26 |
| China          |                7.1361 |              26 |
| Brazil         |                3.1799 |              26 |
| Australia      |                1.3629 |              26 |
| United States  |                     1 |              26 |
| Germany        |                0.8563 |              26 |
| United Kingdom |                0.6724 |              26 |
+----------------+-----------------------+-----------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(STDDEV_POP(Value), 4) AS Exchange_Rate_Volatility,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Official_Exchange_Rate'
    -> GROUP BY Country_Name
    -> ORDER BY Exchange_Rate_Volatility DESC;
+----------------+--------------------------+-----------------+
| Country_Name   | Exchange_Rate_Volatility | Available_Years |
+----------------+--------------------------+-----------------+
| Indonesia      |                2625.1806 |              26 |
| Japan          |                   17.523 |              26 |
| India          |                  14.3665 |              26 |
| South Africa   |                   4.0596 |              26 |
| Brazil         |                   1.3025 |              26 |
| China          |                   0.7351 |              26 |
| Australia      |                    0.236 |              26 |
| Germany        |                   0.1107 |              26 |
| United Kingdom |                   0.0907 |              26 |
| United States  |                        0 |              26 |
+----------------+--------------------------+-----------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Real_Interest_Rate,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Real_Interest_Rate'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Real_Interest_Rate DESC;
+----------------+----------------------------+-----------------+
| Country_Name   | Average_Real_Interest_Rate | Available_Years |
+----------------+----------------------------+-----------------+
| Brazil         |                      34.92 |              26 |
| Indonesia      |                       5.07 |              26 |
| India          |                       4.89 |              23 |
| South Africa   |                        4.5 |              26 |
| Australia      |                       3.69 |              20 |
| United States  |                       2.66 |              22 |
| China          |                       2.24 |              25 |
| Japan          |                       2.24 |              18 |
| United Kingdom |                       0.88 |              15 |
| Germany        |                       NULL |               0 |
+----------------+----------------------------+-----------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Short_Term_Debt,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Short_Term_Debt'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Short_Term_Debt DESC;
+----------------+-------------------------+-----------------+
| Country_Name   | Average_Short_Term_Debt | Available_Years |
+----------------+-------------------------+-----------------+
| South Africa   |                   84.75 |              25 |
| Indonesia      |                   41.51 |              25 |
| Brazil         |                   28.84 |              25 |
| China          |                   25.34 |              25 |
| India          |                   18.02 |              25 |
| Australia      |                    NULL |               0 |
| Germany        |                    NULL |               0 |
| United Kingdom |                    NULL |               0 |
| Japan          |                    NULL |               0 |
| United States  |                    NULL |               0 |
+----------------+-------------------------+-----------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Debt_Service,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Debt_Service_PPG_IMF'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Debt_Service DESC;
+----------------+----------------------+-----------------+
| Country_Name   | Average_Debt_Service | Available_Years |
+----------------+----------------------+-----------------+
| Brazil         |                14.78 |              26 |
| Indonesia      |                 10.1 |              26 |
| South Africa   |                 6.42 |              26 |
| India          |                  5.5 |              26 |
| China          |                 1.76 |              26 |
| Australia      |                 NULL |               0 |
| Germany        |                 NULL |               0 |
| United Kingdom |                 NULL |               0 |
| Japan          |                 NULL |               0 |
| United States  |                 NULL |               0 |
+----------------+----------------------+-----------------+
10 rows in set (0.03 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Government_Expense,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Government_Expense'
    -> GROUP BY Country_Name
    -> ORDER BY Average_Government_Expense DESC;
+----------------+----------------------------+-----------------+
| Country_Name   | Average_Government_Expense | Available_Years |
+----------------+----------------------------+-----------------+
| United Kingdom |                       39.3 |              24 |
| Brazil         |                      30.99 |              14 |
| South Africa   |                      29.76 |              23 |
| Germany        |                       29.3 |              23 |
| Australia      |                      26.35 |              23 |
| United States  |                      23.07 |              24 |
| Japan          |                      16.91 |              23 |
| Indonesia      |                      16.53 |               5 |
| India          |                      15.57 |              20 |
| China          |                       NULL |               0 |
+----------------+----------------------------+-----------------+
10 rows in set (0.02 sec)

mysql> SELECT
    ->     Indicator_Name,
    ->     COUNT(*) AS Total_Records,
    ->     SUM(Value IS NOT NULL) AS Available_Values,
    ->     SUM(Value IS NULL) AS Missing_Values,
    ->     ROUND(
    ->         SUM(Value IS NULL) * 100.0 / COUNT(*), 2
    ->     ) AS Missing_Percentage
    -> FROM financial_risk_indicators_data
    -> GROUP BY Indicator_Name
    -> ORDER BY Missing_Percentage DESC;
+--------------------------------+---------------+------------------+----------------+--------------------+
| Indicator_Name                 | Total_Records | Available_Values | Missing_Values | Missing_Percentage |
+--------------------------------+---------------+------------------+----------------+--------------------+
| Government_Debt                |           260 |              122 |            138 |              53.08 |
| Short_Term_Debt                |           260 |              125 |            135 |              51.92 |
| External_Debt                  |           260 |              130 |            130 |              50.00 |
| Debt_Service_PPG_IMF           |           260 |              130 |            130 |              50.00 |
| Bank_Capital_to_Assets         |           260 |              154 |            106 |              40.77 |
| Bank_Liquid_Reserves_to_Assets |           260 |              160 |            100 |              38.46 |
| Non_Performing_Loans           |           260 |              164 |             96 |              36.92 |
| Government_Expense             |           260 |              179 |             81 |              31.15 |
| Interest_Payments_Revenue      |           260 |              180 |             80 |              30.77 |
| Tax_Revenue                    |           260 |              184 |             76 |              29.23 |
| Real_Interest_Rate             |           260 |              201 |             59 |              22.69 |
| Domestic_Credit_Private_Sector |           260 |              245 |             15 |               5.77 |
| Inflation                      |           260 |              259 |              1 |               0.38 |
| Current_Account_Balance        |           260 |              260 |              0 |               0.00 |
| Foreign_Reserves               |           260 |              260 |              0 |               0.00 |
| Reserves_Months_Imports        |           260 |              260 |              0 |               0.00 |
| GDP_Growth                     |           260 |              260 |              0 |               0.00 |
| GDP_Per_Capita_Growth          |           260 |              260 |              0 |               0.00 |
| Official_Exchange_Rate         |           260 |              260 |              0 |               0.00 |
| Unemployment                   |           260 |              260 |              0 |               0.00 |
+--------------------------------+---------------+------------------+----------------+--------------------+
20 rows in set (0.05 sec)

mysql> SELECT
    ->     Country_Name,
    ->     COUNT(*) AS Total_Records,
    ->     SUM(Value IS NOT NULL) AS Available_Values,
    ->     SUM(Value IS NULL) AS Missing_Values,
    ->     ROUND(
    ->         SUM(Value IS NOT NULL) * 100.0 / COUNT(*), 2
    ->     ) AS Data_Completeness_Percentage
    -> FROM financial_risk_indicators_data
    -> GROUP BY Country_Name
    -> ORDER BY Data_Completeness_Percentage DESC;
+----------------+---------------+------------------+----------------+------------------------------+
| Country_Name   | Total_Records | Available_Values | Missing_Values | Data_Completeness_Percentage |
+----------------+---------------+------------------+----------------+------------------------------+
| South Africa   |           520 |              479 |             41 |                        92.12 |
| Brazil         |           520 |              463 |             57 |                        89.04 |
| India          |           520 |              457 |             63 |                        87.88 |
| Indonesia      |           520 |              415 |            105 |                        79.81 |
| United States  |           520 |              413 |            107 |                        79.42 |
| Australia      |           520 |              411 |            109 |                        79.04 |
| China          |           520 |              395 |            125 |                        75.96 |
| United Kingdom |           520 |              385 |            135 |                        74.04 |
| Japan          |           520 |              323 |            197 |                        62.12 |
| Germany        |           520 |              312 |            208 |                        60.00 |
+----------------+---------------+------------------+----------------+------------------------------+
10 rows in set (0.04 sec)

mysql> SELECT
    ->     Dimension,
    ->     COUNT(*) AS Total_Records,
    ->     SUM(Value IS NOT NULL) AS Available_Values,
    ->     SUM(Value IS NULL) AS Missing_Values,
    ->     ROUND(
    ->         SUM(Value IS NOT NULL) * 100.0 / COUNT(*), 2
    ->     ) AS Completeness_Percentage
    -> FROM financial_risk_indicators_data
    -> GROUP BY Dimension
    -> ORDER BY Completeness_Percentage DESC;
+---------------+---------------+------------------+----------------+-------------------------+
| Dimension     | Total_Records | Available_Values | Missing_Values | Completeness_Percentage |
+---------------+---------------+------------------+----------------+-------------------------+
| Macroeconomic |          1300 |             1240 |             60 |                   95.38 |
| External      |          1820 |             1425 |            395 |                   78.30 |
| Banking       |          1040 |              723 |            317 |                   69.52 |
| Fiscal        |          1040 |              665 |            375 |                   63.94 |
+---------------+---------------+------------------+----------------+-------------------------+
4 rows in set (0.09 sec)

mysql> SELECT
    ->     Year,
    ->     COUNT(*) AS Total_Records,
    ->     SUM(Value IS NOT NULL) AS Available_Values,
    ->     SUM(Value IS NULL) AS Missing_Values,
    ->     ROUND(
    ->         SUM(Value IS NOT NULL) * 100.0 / COUNT(*), 2
    ->     ) AS Completeness_Percentage
    -> FROM financial_risk_indicators_data
    -> GROUP BY Year
    -> ORDER BY Year;
+------+---------------+------------------+----------------+-------------------------+
| Year | Total_Records | Available_Values | Missing_Values | Completeness_Percentage |
+------+---------------+------------------+----------------+-------------------------+
| 2000 |           200 |              136 |             64 |                   68.00 |
| 2001 |           200 |              143 |             57 |                   71.50 |
| 2002 |           200 |              146 |             54 |                   73.00 |
| 2003 |           200 |              146 |             54 |                   73.00 |
| 2004 |           200 |              145 |             55 |                   72.50 |
| 2005 |           200 |              152 |             48 |                   76.00 |
| 2006 |           200 |              150 |             50 |                   75.00 |
| 2007 |           200 |              150 |             50 |                   75.00 |
| 2008 |           200 |              160 |             40 |                   80.00 |
| 2009 |           200 |              161 |             39 |                   80.50 |
| 2010 |           200 |              163 |             37 |                   81.50 |
| 2011 |           200 |              165 |             35 |                   82.50 |
| 2012 |           200 |              165 |             35 |                   82.50 |
| 2013 |           200 |              166 |             34 |                   83.00 |
| 2014 |           200 |              167 |             33 |                   83.50 |
| 2015 |           200 |              167 |             33 |                   83.50 |
| 2016 |           200 |              168 |             32 |                   84.00 |
| 2017 |           200 |              168 |             32 |                   84.00 |
| 2018 |           200 |              167 |             33 |                   83.50 |
| 2019 |           200 |              163 |             37 |                   81.50 |
| 2020 |           200 |              162 |             38 |                   81.00 |
| 2021 |           200 |              162 |             38 |                   81.00 |
| 2022 |           200 |              164 |             36 |                   82.00 |
| 2023 |           200 |              151 |             49 |                   75.50 |
| 2024 |           200 |              147 |             53 |                   73.50 |
| 2025 |           200 |              119 |             81 |                   59.50 |
+------+---------------+------------------+----------------+-------------------------+
26 rows in set (0.03 sec)

mysql> SELECT
    ->     Indicator_Name,
    ->     Dimension,
    ->     COUNT(Value) AS Available_Records,
    ->     ROUND(AVG(Value), 2) AS Average_Value,
    ->     ROUND(MIN(Value), 2) AS Minimum_Value,
    ->     ROUND(MAX(Value), 2) AS Maximum_Value,
    ->     ROUND(STDDEV_POP(Value), 2) AS Standard_Deviation
    -> FROM financial_risk_indicators_data
    -> GROUP BY Indicator_Name, Dimension
    -> ORDER BY Dimension, Indicator_Name;
+--------------------------------+---------------+-------------------+-----------------+---------------+------------------+--------------------+
| Indicator_Name                 | Dimension     | Available_Records | Average_Value   | Minimum_Value | Maximum_Value    | Standard_Deviation |
+--------------------------------+---------------+-------------------+-----------------+---------------+------------------+--------------------+
| Bank_Capital_to_Assets         | Banking       |               154 |            7.54 |          3.28 |            14.62 |               2.31 |
| Bank_Liquid_Reserves_to_Assets | Banking       |               160 |           14.06 |          0.47 |            40.78 |              12.19 |
| Domestic_Credit_Private_Sector | Banking       |               245 |          112.59 |         27.25 |           219.13 |              52.66 |
| Non_Performing_Loans           | Banking       |               164 |            2.56 |          0.56 |             9.98 |               1.76 |
| Current_Account_Balance        | External      |               260 |           -0.33 |         -7.55 |              9.8 |               3.55 |
| Debt_Service_PPG_IMF           | External      |               130 |            7.71 |          0.45 |            39.36 |               7.09 |
| External_Debt                  | External      |               130 |           27.24 |          8.23 |            93.49 |               14.4 |
| Foreign_Reserves               | External      |               260 | 508835668276.32 | 7626856919.15 | 3900039302991.08 |    833465851202.72 |
| Official_Exchange_Rate         | External      |               260 |         1184.88 |           0.5 |         16477.87 |            3586.61 |
| Reserves_Months_Imports        | External      |               260 |            6.51 |          0.53 |            25.39 |               5.54 |
| Short_Term_Debt                | External      |               125 |           39.69 |          5.21 |           137.29 |              27.99 |
| Government_Debt                | Fiscal        |               122 |           75.37 |         18.14 |           194.68 |              37.73 |
| Government_Expense             | Fiscal        |               179 |           26.14 |         13.73 |            47.53 |               7.88 |
| Interest_Payments_Revenue      | Fiscal        |               180 |           11.86 |          0.97 |            45.24 |              10.02 |
| Tax_Revenue                    | Fiscal        |               184 |           16.13 |          6.93 |            26.89 |               6.63 |
| GDP_Growth                     | Macroeconomic |               260 |            3.23 |        -10.05 |            14.15 |               3.26 |
| GDP_Per_Capita_Growth          | Macroeconomic |               260 |            2.42 |         -10.2 |            13.56 |               3.17 |
| Inflation                      | Macroeconomic |               259 |            3.54 |         -1.35 |            14.71 |               2.79 |
| Real_Interest_Rate             | Macroeconomic |               201 |            7.52 |         -3.85 |             48.5 |              11.34 |
| Unemployment                   | Macroeconomic |               260 |            7.87 |          2.35 |            34.01 |               6.53 |
+--------------------------------+---------------+-------------------+-----------------+---------------+------------------+--------------------+
20 rows in set (0.04 sec)

mysql> SELECT
    ->     Country_Name,
    ->     Year,
    ->     Value AS GDP_Growth
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'GDP_Growth'
    -> AND Year = 2020
    -> ORDER BY GDP_Growth ASC;
+----------------+------+--------------------+
| Country_Name   | Year | GDP_Growth         |
+----------------+------+--------------------+
| United Kingdom | 2020 |   -10.047896637362 |
| South Africa   | 2020 |   -6.1689177146757 |
| India          | 2020 |  -5.77772470687303 |
| Japan          | 2020 |  -4.28327942675573 |
| Germany        | 2020 |  -4.13191443239947 |
| Brazil         | 2020 |   -3.2767587964736 |
| United States  | 2020 |    -2.081375977796 |
| Indonesia      | 2020 |  -2.06551182934165 |
| Australia      | 2020 | -0.133531904304775 |
| China          | 2020 |   2.33950385203023 |
+----------------+------+--------------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     Indicator_Name,
    ->     COALESCE(
    ->         CAST(ROUND(AVG(Value), 2) AS CHAR),
    ->         'No Data'
    ->     ) AS Average_Value
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Government_Debt'
    -> GROUP BY Country_Name, Indicator_Name
    -> ORDER BY Country_Name;
+----------------+-----------------+---------------+
| Country_Name   | Indicator_Name  | Average_Value |
+----------------+-----------------+---------------+
| Australia      | Government_Debt | 38.19         |
| Brazil         | Government_Debt | 75.18         |
| China          | Government_Debt | No Data       |
| Germany        | Government_Debt | No Data       |
| India          | Government_Debt | 54.69         |
| Indonesia      | Government_Debt | 31.54         |
| Japan          | Government_Debt | No Data       |
| South Africa   | Government_Debt | 64.93         |
| United Kingdom | Government_Debt | 128.46        |
| United States  | Government_Debt | 83.9          |
+----------------+-----------------+---------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     CONCAT(Country_Name, ' - ', Indicator_Name) AS Country_Indicator,
    ->     CONCAT(ROUND(AVG(Value), 2), ' (Average)') AS Result
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Inflation'
    -> GROUP BY Country_Name, Indicator_Name
    -> ORDER BY AVG(Value) DESC;
+----------------------------+----------------+
| Country_Indicator          | Result         |
+----------------------------+----------------+
| Brazil - Inflation         | 6.23 (Average) |
| India - Inflation          | 5.95 (Average) |
| Indonesia - Inflation      | 5.67 (Average) |
| South Africa - Inflation   | 5.17 (Average) |
| Australia - Inflation      | 2.87 (Average) |
| United States - Inflation  | 2.58 (Average) |
| United Kingdom - Inflation | 2.52 (Average) |
| China - Inflation          | 1.94 (Average) |
| Germany - Inflation        | 1.91 (Average) |
| Japan - Inflation          | 0.52 (Average) |
+----------------------------+----------------+
10 rows in set (0.02 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_Inflation
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Inflation'
    -> GROUP BY Country_Name
    -> HAVING AVG(Value) > 4
    -> ORDER BY Average_Inflation DESC;
+--------------+-------------------+
| Country_Name | Average_Inflation |
+--------------+-------------------+
| Brazil       |              6.23 |
| India        |              5.95 |
| Indonesia    |              5.67 |
| South Africa |              5.17 |
+--------------+-------------------+
4 rows in set (0.03 sec)

mysql> SELECT
    ->     Country_Name,
    ->     Year,
    ->     ROUND(Value, 2) AS GDP_Growth
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'GDP_Growth'
    -> AND Year BETWEEN 2020 AND 2025
    -> ORDER BY Country_Name, Year;
+----------------+------+------------+
| Country_Name   | Year | GDP_Growth |
+----------------+------+------------+
| Australia      | 2020 |      -0.13 |
| Australia      | 2021 |       2.01 |
| Australia      | 2022 |       4.25 |
| Australia      | 2023 |       3.58 |
| Australia      | 2024 |       1.37 |
| Australia      | 2025 |       1.35 |
| Brazil         | 2020 |      -3.28 |
| Brazil         | 2021 |       4.76 |
| Brazil         | 2022 |       3.02 |
| Brazil         | 2023 |       3.24 |
| Brazil         | 2024 |       3.42 |
| Brazil         | 2025 |       2.29 |
| China          | 2020 |       2.34 |
| China          | 2021 |       8.57 |
| China          | 2022 |       3.13 |
| China          | 2023 |       5.42 |
| China          | 2024 |       4.96 |
| China          | 2025 |       4.96 |
| Germany        | 2020 |      -4.13 |
| Germany        | 2021 |       3.91 |
| Germany        | 2022 |       1.81 |
| Germany        | 2023 |      -0.87 |
| Germany        | 2024 |       -0.5 |
| Germany        | 2025 |       0.24 |
| India          | 2020 |      -5.78 |
| India          | 2021 |       9.69 |
| India          | 2022 |       7.61 |
| India          | 2023 |       7.21 |
| India          | 2024 |        7.1 |
| India          | 2025 |       7.57 |
| Indonesia      | 2020 |      -2.07 |
| Indonesia      | 2021 |        3.7 |
| Indonesia      | 2022 |       5.31 |
| Indonesia      | 2023 |       5.05 |
| Indonesia      | 2024 |       5.03 |
| Indonesia      | 2025 |       5.11 |
| Japan          | 2020 |      -4.28 |
| Japan          | 2021 |       3.56 |
| Japan          | 2022 |       1.33 |
| Japan          | 2023 |       0.72 |
| Japan          | 2024 |      -0.24 |
| Japan          | 2025 |       1.19 |
| South Africa   | 2020 |      -6.17 |
| South Africa   | 2021 |       4.86 |
| South Africa   | 2022 |       2.06 |
| South Africa   | 2023 |       0.81 |
| South Africa   | 2024 |       0.53 |
| South Africa   | 2025 |       1.11 |
| United Kingdom | 2020 |     -10.05 |
| United Kingdom | 2021 |       8.54 |
| United Kingdom | 2022 |       5.15 |
| United Kingdom | 2023 |       0.27 |
| United Kingdom | 2024 |       1.08 |
| United Kingdom | 2025 |       1.39 |
| United States  | 2020 |      -2.08 |
| United States  | 2021 |       6.15 |
| United States  | 2022 |       2.52 |
| United States  | 2023 |       2.93 |
| United States  | 2024 |       2.79 |
| United States  | 2025 |       2.16 |
+----------------+------+------------+
60 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_NPL,
    ->     RANK() OVER (ORDER BY AVG(Value) DESC) AS Country_Rank
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'NPL'
    -> AND Value IS NOT NULL
    -> GROUP BY Country_Name
    -> ORDER BY Country_Rank;
Empty set (0.01 sec)

mysql> SELECT DISTINCT Indicator_Name
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name LIKE '%NPL%';
Empty set (0.01 sec)

mysql> SELECT DISTINCT Indicator_Name
    -> FROM financial_risk_indicators_data
    -> WHERE Dimension = 'Banking'
    -> ORDER BY Indicator_Name;
+--------------------------------+
| Indicator_Name                 |
+--------------------------------+
| Bank_Capital_to_Assets         |
| Bank_Liquid_Reserves_to_Assets |
| Domestic_Credit_Private_Sector |
| Non_Performing_Loans           |
+--------------------------------+
4 rows in set (0.02 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_NPL,
    ->     RANK() OVER (ORDER BY AVG(Value) DESC) AS Country_Rank
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Non_Performing_Loans'
    -> GROUP BY Country_Name
    -> ORDER BY Country_Rank;
+----------------+-------------+--------------+
| Country_Name   | Average_NPL | Country_Rank |
+----------------+-------------+--------------+
| India          |        5.42 |            1 |
| South Africa   |        4.16 |            2 |
| Brazil         |        2.98 |            3 |
| Indonesia      |        2.66 |            4 |
| United States  |        1.87 |            5 |
| United Kingdom |        1.81 |            6 |
| Japan          |        1.62 |            7 |
| Germany        |        1.61 |            8 |
| China          |         1.5 |            9 |
| Australia      |        1.14 |           10 |
+----------------+-------------+--------------+
10 rows in set (0.03 sec)

mysql> SELECT
    ->     Country_Name,
    ->     IFNULL(
    ->         ROUND(AVG(Value), 2),
    ->         0
    ->     ) AS Government_Debt,
    ->     CASE
    ->         WHEN COUNT(Value) = 0 THEN 'Missing'
    ->         ELSE 'Available'
    ->     END AS Data_Status
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Government_Debt'
    -> GROUP BY Country_Name
    -> ORDER BY Government_Debt DESC;
+----------------+-----------------+-------------+
| Country_Name   | Government_Debt | Data_Status |
+----------------+-----------------+-------------+
| United Kingdom |          128.46 | Available   |
| United States  |            83.9 | Available   |
| Brazil         |           75.18 | Available   |
| South Africa   |           64.93 | Available   |
| India          |           54.69 | Available   |
| Australia      |           38.19 | Available   |
| Indonesia      |           31.54 | Available   |
| China          |               0 | Missing     |
| Germany        |               0 | Missing     |
| Japan          |               0 | Missing     |
+----------------+-----------------+-------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_GDP_Growth,
    ->     COUNT(Value) AS Available_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'GDP_Growth'
    -> AND Country_Name IN ('India', 'China', 'United States')
    -> GROUP BY Country_Name
    -> ORDER BY Average_GDP_Growth DESC;
+---------------+--------------------+-----------------+
| Country_Name  | Average_GDP_Growth | Available_Years |
+---------------+--------------------+-----------------+
| China         |               8.07 |              26 |
| India         |               6.25 |              26 |
| United States |               2.22 |              26 |
+---------------+--------------------+-----------------+
3 rows in set (0.03 sec)

mysql> SELECT COUNT(*) AS Total_Countries
    -> FROM country_info;
+-----------------+
| Total_Countries |
+-----------------+
|              10 |
+-----------------+
1 row in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     COUNT(*) AS Total_Years,
    ->     SUM(
    ->         CASE
    ->             WHEN Value < 0 THEN 1
    ->             ELSE 0
    ->         END
    ->     ) AS Negative_Growth_Years
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'GDP_Growth'
    -> GROUP BY Country_Name
    -> ORDER BY Negative_Growth_Years DESC;
+----------------+-------------+-----------------------+
| Country_Name   | Total_Years | Negative_Growth_Years |
+----------------+-------------+-----------------------+
| Germany        |          26 |                     6 |
| Japan          |          26 |                     6 |
| Brazil         |          26 |                     4 |
| United Kingdom |          26 |                     3 |
| United States  |          26 |                     2 |
| South Africa   |          26 |                     2 |
| Australia      |          26 |                     1 |
| Indonesia      |          26 |                     1 |
| India          |          26 |                     1 |
| China          |          26 |                     0 |
+----------------+-------------+-----------------------+
10 rows in set (0.03 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(MAX(Value), 2) AS Highest_GDP_Growth,
    ->     ROUND(MIN(Value), 2) AS Lowest_GDP_Growth,
    ->     ROUND(MAX(Value) - MIN(Value), 2) AS Growth_Range
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'GDP_Growth'
    -> GROUP BY Country_Name
    -> ORDER BY Growth_Range DESC;
+----------------+--------------------+-------------------+--------------+
| Country_Name   | Highest_GDP_Growth | Lowest_GDP_Growth | Growth_Range |
+----------------+--------------------+-------------------+--------------+
| United Kingdom |               8.54 |            -10.05 |        18.59 |
| India          |               9.69 |             -5.78 |        15.47 |
| China          |              14.15 |              2.34 |        11.81 |
| South Africa   |                5.6 |             -6.17 |        11.77 |
| Brazil         |               7.53 |             -3.55 |        11.07 |
| Japan          |               4.14 |             -5.94 |        10.07 |
| Germany        |               4.13 |             -5.54 |         9.68 |
| United States  |               6.15 |             -2.58 |         8.73 |
| Indonesia      |               6.35 |             -2.07 |         8.41 |
| Australia      |               4.25 |             -0.13 |         4.39 |
+----------------+--------------------+-------------------+--------------+
10 rows in set (0.03 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(AVG(Value), 2) AS Average_NPL,
    ->     COUNT(Value) AS Available_Years,
    ->     RANK() OVER (ORDER BY AVG(Value) DESC) AS NPL_Rank
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Non_Performing_Loans'
    -> GROUP BY Country_Name
    -> ORDER BY NPL_Rank;
+----------------+-------------+-----------------+----------+
| Country_Name   | Average_NPL | Available_Years | NPL_Rank |
+----------------+-------------+-----------------+----------+
| India          |        5.42 |              17 |        1 |
| South Africa   |        4.16 |              17 |        2 |
| Brazil         |        2.98 |              21 |        3 |
| Indonesia      |        2.66 |              21 |        4 |
| United States  |        1.87 |              17 |        5 |
| United Kingdom |        1.81 |              19 |        6 |
| Japan          |        1.62 |              13 |        7 |
| Germany        |        1.61 |               4 |        8 |
| China          |         1.5 |              15 |        9 |
| Australia      |        1.14 |              20 |       10 |
+----------------+-------------+-----------------+----------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Name,
    ->     Dimension,
    ->     COUNT(DISTINCT Indicator_Name) AS Total_Indicators,
    ->     COUNT(DISTINCT CASE
    ->         WHEN Value IS NOT NULL THEN Indicator_Name
    ->     END) AS Available_Indicators
    -> FROM financial_risk_indicators_data
    -> GROUP BY Country_Name, Dimension
    -> ORDER BY Country_Name, Dimension;
+----------------+---------------+------------------+----------------------+
| Country_Name   | Dimension     | Total_Indicators | Available_Indicators |
+----------------+---------------+------------------+----------------------+
| Australia      | Banking       |                4 |                    4 |
| Australia      | External      |                7 |                    4 |
| Australia      | Fiscal        |                4 |                    4 |
| Australia      | Macroeconomic |                5 |                    5 |
| Brazil         | Banking       |                4 |                    4 |
| Brazil         | External      |                7 |                    7 |
| Brazil         | Fiscal        |                4 |                    4 |
| Brazil         | Macroeconomic |                5 |                    5 |
| China          | Banking       |                4 |                    3 |
| China          | External      |                7 |                    7 |
| China          | Fiscal        |                4 |                    2 |
| China          | Macroeconomic |                5 |                    5 |
| Germany        | Banking       |                4 |                    3 |
| Germany        | External      |                7 |                    4 |
| Germany        | Fiscal        |                4 |                    3 |
| Germany        | Macroeconomic |                5 |                    4 |
| India          | Banking       |                4 |                    4 |
| India          | External      |                7 |                    7 |
| India          | Fiscal        |                4 |                    4 |
| India          | Macroeconomic |                5 |                    5 |
| Indonesia      | Banking       |                4 |                    4 |
| Indonesia      | External      |                7 |                    7 |
| Indonesia      | Fiscal        |                4 |                    4 |
| Indonesia      | Macroeconomic |                5 |                    5 |
| Japan          | Banking       |                4 |                    4 |
| Japan          | External      |                7 |                    4 |
| Japan          | Fiscal        |                4 |                    1 |
| Japan          | Macroeconomic |                5 |                    5 |
| South Africa   | Banking       |                4 |                    4 |
| South Africa   | External      |                7 |                    7 |
| South Africa   | Fiscal        |                4 |                    4 |
| South Africa   | Macroeconomic |                5 |                    5 |
| United Kingdom | Banking       |                4 |                    3 |
| United Kingdom | External      |                7 |                    4 |
| United Kingdom | Fiscal        |                4 |                    4 |
| United Kingdom | Macroeconomic |                5 |                    5 |
| United States  | Banking       |                4 |                    4 |
| United States  | External      |                7 |                    4 |
| United States  | Fiscal        |                4 |                    4 |
| United States  | Macroeconomic |                5 |                    5 |
+----------------+---------------+------------------+----------------------+
40 rows in set (0.06 sec)

mysql> SELECT
    ->     Country_Name,
    ->     ROUND(MIN(Value), 2) AS Minimum_Exchange_Rate,
    ->     ROUND(MAX(Value), 2) AS Maximum_Exchange_Rate,
    ->     ROUND(
    ->         ((MAX(Value) - MIN(Value)) / NULLIF(MIN(Value), 0)) * 100,
    ->         2
    ->     ) AS Percentage_Range
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Official_Exchange_Rate'
    -> GROUP BY Country_Name
    -> ORDER BY Percentage_Range DESC;
+----------------+-----------------------+-----------------------+------------------+
| Country_Name   | Minimum_Exchange_Rate | Maximum_Exchange_Rate | Percentage_Range |
+----------------+-----------------------+-----------------------+------------------+
| Brazil         |                  1.67 |                  5.59 |              234 |
| South Africa   |                  6.36 |                 18.45 |           190.13 |
| India          |                 41.35 |                 87.16 |           110.79 |
| Australia      |                  0.97 |                  1.93 |           100.19 |
| Indonesia      |               8421.78 |              16477.87 |            95.66 |
| Japan          |                 79.79 |                151.37 |             89.7 |
| Germany        |                  0.68 |                  1.12 |            64.21 |
| United Kingdom |                   0.5 |                  0.81 |            62.33 |
| China          |                  6.14 |                  8.28 |            34.75 |
| United States  |                     1 |                     1 |                0 |
+----------------+-----------------------+-----------------------+------------------+
10 rows in set (0.02 sec)

mysql> SELECT
    ->     Year,
    ->     COUNT(*) AS Total_Observations,
    ->     COUNT(Value) AS Available_Observations,
    ->     ROUND(
    ->         COUNT(Value) * 100.0 / COUNT(*),
    ->         2
    ->     ) AS Completeness_Percentage
    -> FROM financial_risk_indicators_data
    -> GROUP BY Year
    -> ORDER BY Year;
+------+--------------------+------------------------+-------------------------+
| Year | Total_Observations | Available_Observations | Completeness_Percentage |
+------+--------------------+------------------------+-------------------------+
| 2000 |                200 |                    136 |                   68.00 |
| 2001 |                200 |                    143 |                   71.50 |
| 2002 |                200 |                    146 |                   73.00 |
| 2003 |                200 |                    146 |                   73.00 |
| 2004 |                200 |                    145 |                   72.50 |
| 2005 |                200 |                    152 |                   76.00 |
| 2006 |                200 |                    150 |                   75.00 |
| 2007 |                200 |                    150 |                   75.00 |
| 2008 |                200 |                    160 |                   80.00 |
| 2009 |                200 |                    161 |                   80.50 |
| 2010 |                200 |                    163 |                   81.50 |
| 2011 |                200 |                    165 |                   82.50 |
| 2012 |                200 |                    165 |                   82.50 |
| 2013 |                200 |                    166 |                   83.00 |
| 2014 |                200 |                    167 |                   83.50 |
| 2015 |                200 |                    167 |                   83.50 |
| 2016 |                200 |                    168 |                   84.00 |
| 2017 |                200 |                    168 |                   84.00 |
| 2018 |                200 |                    167 |                   83.50 |
| 2019 |                200 |                    163 |                   81.50 |
| 2020 |                200 |                    162 |                   81.00 |
| 2021 |                200 |                    162 |                   81.00 |
| 2022 |                200 |                    164 |                   82.00 |
| 2023 |                200 |                    151 |                   75.50 |
| 2024 |                200 |                    147 |                   73.50 |
| 2025 |                200 |                    119 |                   59.50 |
+------+--------------------+------------------------+-------------------------+
26 rows in set (0.01 sec)

mysql> SELECT
    ->     Year,
    ->     Value
    -> FROM financial_risk_indicators_data
    -> WHERE Country_Name = 'United States'
    ->   AND Indicator_Name = 'Official_Exchange_Rate'
    -> ORDER BY Year;
+------+-------+
| Year | Value |
+------+-------+
| 2000 |     1 |
| 2001 |     1 |
| 2002 |     1 |
| 2003 |     1 |
| 2004 |     1 |
| 2005 |     1 |
| 2006 |     1 |
| 2007 |     1 |
| 2008 |     1 |
| 2009 |     1 |
| 2010 |     1 |
| 2011 |     1 |
| 2012 |     1 |
| 2013 |     1 |
| 2014 |     1 |
| 2015 |     1 |
| 2016 |     1 |
| 2017 |     1 |
| 2018 |     1 |
| 2019 |     1 |
| 2020 |     1 |
| 2021 |     1 |
| 2022 |     1 |
| 2023 |     1 |
| 2024 |     1 |
| 2025 |     1 |
+------+-------+
26 rows in set (0.03 sec)

mysql> SELECT
    ->     Country_Name,
    ->     COUNT(Value) AS Available_Years,
    ->     COUNT(*) - COUNT(Value) AS Missing_Years,
    ->     ROUND(COUNT(Value) * 100.0 / COUNT(*), 2) AS Data_Completeness
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Government_Debt'
    -> GROUP BY Country_Name
    -> ORDER BY Data_Completeness DESC;
+----------------+-----------------+---------------+-------------------+
| Country_Name   | Available_Years | Missing_Years | Data_Completeness |
+----------------+-----------------+---------------+-------------------+
| United Kingdom |              25 |             1 |             96.15 |
| United States  |              25 |             1 |             96.15 |
| Australia      |              23 |             3 |             88.46 |
| India          |              19 |             7 |             73.08 |
| Brazil         |              15 |            11 |             57.69 |
| South Africa   |              11 |            15 |             42.31 |
| Indonesia      |               4 |            22 |             15.38 |
| China          |               0 |            26 |              0.00 |
| Germany        |               0 |            26 |              0.00 |
| Japan          |               0 |            26 |              0.00 |
+----------------+-----------------+---------------+-------------------+
10 rows in set (0.01 sec)

mysql> SELECT
    ->     Year,
    ->     COUNT(*) AS Total_Countries,
    ->     COUNT(Value) AS Available_Countries,
    ->     COUNT(*) - COUNT(Value) AS Missing_Countries
    -> FROM financial_risk_indicators_data
    -> WHERE Indicator_Name = 'Government_Debt'
    -> GROUP BY Year
    -> ORDER BY Year;
+------+-----------------+---------------------+-------------------+
| Year | Total_Countries | Available_Countries | Missing_Countries |
+------+-----------------+---------------------+-------------------+
| 2000 |              10 |                   5 |                 5 |
| 2001 |              10 |                   4 |                 6 |
| 2002 |              10 |                   5 |                 5 |
| 2003 |              10 |                   5 |                 5 |
| 2004 |              10 |                   4 |                 6 |
| 2005 |              10 |                   4 |                 6 |
| 2006 |              10 |                   4 |                 6 |
| 2007 |              10 |                   4 |                 6 |
| 2008 |              10 |                   5 |                 5 |
| 2009 |              10 |                   5 |                 5 |
| 2010 |              10 |                   5 |                 5 |
| 2011 |              10 |                   5 |                 5 |
| 2012 |              10 |                   5 |                 5 |
| 2013 |              10 |                   5 |                 5 |
| 2014 |              10 |                   5 |                 5 |
| 2015 |              10 |                   6 |                 4 |
| 2016 |              10 |                   6 |                 4 |
| 2017 |              10 |                   6 |                 4 |
| 2018 |              10 |                   6 |                 4 |
| 2019 |              10 |                   5 |                 5 |
| 2020 |              10 |                   5 |                 5 |
| 2021 |              10 |                   5 |                 5 |
| 2022 |              10 |                   5 |                 5 |
| 2023 |              10 |                   4 |                 6 |
| 2024 |              10 |                   4 |                 6 |
| 2025 |              10 |                   0 |                10 |
+------+-----------------+---------------------+-------------------+
26 rows in set (0.01 sec)

mysql> SELECT
    ->     Country_Code,
    ->     Year,
    ->     Indicator_Code,
    ->     COUNT(*) AS Duplicate_Count
    -> FROM financial_risk_indicators_data
    -> GROUP BY Country_Code, Year, Indicator_Code
    -> HAVING COUNT(*) > 1;
Empty set (0.04 sec)

mysql> SELECT
    ->     COUNT(*) AS Total_Rows,
    ->     COUNT(DISTINCT Country_Code) AS Total_Countries,
    ->     COUNT(DISTINCT Indicator_Code) AS Total_Indicators,
    ->     COUNT(DISTINCT Year) AS Total_Years,
    ->     SUM(Value IS NULL) AS Missing_Values,
    ->     COUNT(Value) AS Available_Values
    -> FROM financial_risk_indicators_data;
+------------+-----------------+------------------+-------------+----------------+------------------+
| Total_Rows | Total_Countries | Total_Indicators | Total_Years | Missing_Values | Available_Values |
+------------+-----------------+------------------+-------------+----------------+------------------+
|       5200 |              10 |               20 |          26 |           1147 |             4053 |
+------------+-----------------+------------------+-------------+----------------+------------------+
1 row in set (0.09 sec)

mysql>