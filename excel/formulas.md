# Excel Formulas (table name: `tblSales`)

## Helper columns
```
Year          =YEAR([@[Order Date]])
Month         =TEXT([@[Order Date]],"mmm")
Ship Days     =[@[Ship Date]]-[@[Order Date]]
Profit Margin =[@Profit]/[@Sales]
Status        =IF([@Profit]<0,"Loss","Profit")
Discount Band =IFS([@Discount]=0,"No discount",[@Discount]<=0.2,"Up to 20%",[@Discount]<=0.4,"20-40%",TRUE,"Above 40%")
```

## KPIs
```
Total Sales    =SUM(tblSales[Sales])                  -> 3,286,700.16
Total Profit   =SUM(tblSales[Profit])                 -> 375,618.66
Total Quantity =SUM(tblSales[Quantity])               -> 9,820
Total Orders   =COUNTA(tblSales[Order ID])            -> 2,178
Profit Margin  =SUM(tblSales[Profit])/SUM(tblSales[Sales]) -> 11.43%
```

## Lookups and conditional aggregation
```
South 2025 sales =SUMIFS(tblSales[Sales], tblSales[Region], "South", tblSales[Year], 2025)  -> 404,824.36
Loss orders      =COUNTIFS(tblSales[Profit], "<0")                                         -> 958
Std Class days   =AVERAGEIFS(tblSales[Ship Days], tblSales[Ship Mode], "Standard Class")   -> 6.44
XLOOKUP          =XLOOKUP("C-1058", tblSales[Customer ID], tblSales[Customer Name], "Not found")
VLOOKUP          =VLOOKUP("C-1058", tblSales[[Customer ID]:[Customer Name]], 2, FALSE)
```

## Pivot / dashboard notes
- Pivot: Rows = Region, Columns = Category, Values = Sum of Sales and Profit; Calculated Field `=Profit/Sales`.
- Top 10 customers: Value Filters > Top 10 by Sum of Sales.
- Conditional formatting: Profit < 0 = light red fill; Data Bars on Sales.
- Slicers: Region, Category, Year, connected to all pivots.
