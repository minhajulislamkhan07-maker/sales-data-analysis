# Tableau Calculated Fields

```
// Profit Ratio
SUM([Profit]) / SUM([Sales])

// Ship Days
DATEDIFF('day', [Order Date], [Ship Date])

// Top N filter (parameter: Top N, integer, default 5)
RANK(SUM([Sales])) <= [Top N]

// Customer lifetime sales
{ FIXED [Customer ID] : SUM([Sales]) }

// Customer first order date
{ FIXED [Customer ID] : MIN([Order Date]) }

// Region share of total sales
SUM([Sales]) / SUM({ FIXED [Region] : SUM([Sales]) })

// YoY Growth %
(ZN(SUM([Sales])) - LOOKUP(ZN(SUM([Sales])), -1))
  / ABS(LOOKUP(ZN(SUM([Sales])), -1))

// Discount Band
IF [Discount] = 0 THEN "1. No discount"
ELSEIF [Discount] <= 0.2 THEN "2. Up to 20%"
ELSEIF [Discount] <= 0.4 THEN "3. 20-40%"
ELSE "4. Above 40%"
END

// Dynamic measure (parameter: Choose Measure)
CASE [Choose Measure]
WHEN 'Sales' THEN SUM([Sales])
WHEN 'Profit' THEN SUM([Profit])
ELSE SUM([Quantity])
END
```

Expected checks: Sales 3.29M, Profit 375.6K, Ratio 11.43%, YoY 2024 = 4.02%, 2025 = 20.28%.
