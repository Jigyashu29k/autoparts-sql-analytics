# AutoParts Pro

An individual Data Management project by Jigyashu Kajal. This MySQL 8 portfolio version models a spare parts retailer using ten related tables. Two linking tables connect parts to suppliers and vehicle models.

## Run the reports

1. In MySQL Workbench, create and select an empty schema for this example.
2. Run `01_setup.sql` once to load the sample data, OrderTotals view and order status/date index.
3. Run `02_reports.sql` in the same schema. Each result has a matching CSV in this folder.

## Sample results

| Report | What to check |
| --- | --- |
| Orders | Two completed orders total $403.48. The pending order adds $90.50 to open commitments. |
| Customer spending | Completed orders only. The two customer totals are $228.00 and $175.48. |
| Parts with more than three units sold | Four spark plugs qualify. Three pending oil filters are excluded. |
| Reorder | Car batteries have four units on hand against a threshold of six. |
| Corolla engine parts | Oil filter at $15.50 and air filter at $22.00. |

## Reporting decisions

The original coursework counted all order statuses. This revision keeps all orders visible in the summary and counts only completed orders in spending and unit sales. Completion is a proxy for a sale in this example. The dataset does not track payments. Sample phone numbers were removed and emails use example.com. The portfolio index covers status and date instead of duplicating the MySQL foreign key index on the line item part ID.

The five report outputs and foreign key relationships were checked with SQLite using an adapted auto-increment declaration and a CONCAT function. Native MySQL 8 execution remains unverified.
