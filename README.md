# Restaurant Sales SQL

Relational database project for restaurant sales management,
payment reconciliation and business analytics.

## Technologies

- MySQL 8.0.16+
- SQL
- Python
- SQLite for portable testing

## Features

- Relational database design
- Primary and foreign keys
- Transaction management
- Cash and card payment tracking
- Tip management
- Daily shift reporting
- Outstanding balance detection
- Product performance analysis
- Automated integrity checks

## Database structure

| Table | Purpose |
|---|---|
| menu_items | Products and current prices |
| tickets | Sales and business shifts |
| ticket_lines | Products sold and historical prices |
| payments | Payments and tips |

## Installation

Create a new empty MySQL database and execute:

1. 01_schema.sql
2. 02_sample.sql
3. 03_reports.sql

## Expected results

| Metric | MXN |
|---|---:|
| Total billed | 625.00 |
| Collected sales | 540.00 |
| Tips | 44.00 |
| Outstanding balance | 85.00 |

All monetary values are stored as integer cents.

## Testing

Run the portable verification script:

```bash
python verify.py




```

## Privacy

All records are fictional.
No real customer or business information is included.

## Development

AI-assisted educational portfolio project.
