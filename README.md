# Bank & Ledger Reconciliation

An end-to-end data analytics project comparing bank transactions with company ledger records. SQL Server identifies and explains differences, and Power BI presents the results in an interactive report.

![Bank and Ledger Reconciliation Dashboard](Bank_Reconciliation_Dashboard.png)

## Project objective

Determine how many records match, identify the reasons for differences, and check whether the net difference between the bank and ledger totals is fully explained.

## Data source

The bank and ledger datasets were generated using Claude for this simulated project. The records are synthetic and do not represent a real company's transactions.

## Tools

- SQL Server and T-SQL for cleaning, matching, classification, and validation
- Power BI Desktop and DAX for measures, visuals, and interactive filtering

## Business questions

- What percentage of reconciliation rows match?
- Which differences create the most review work?
- How do review counts vary by month?
- What is the value of the differences, and is any net difference unexplained?
- Which records cross a month boundary?

## Results

| Metric | Result |
| --- | ---: |
| Reconciliation rows | 20,300 |
| Matched rows | 18,800 |
| Items to review | 1,500 |
| Match rate | 92.61% |
| Value of differences | R1,090,946.23 |
| Records crossing months | 94 |
| Unexplained net difference | R0.00 |

## Findings

| Reason for review | Items |
| --- | ---: |
| Different dates | 700 |
| Different amounts | 200 |
| Missing from bank | 200 |
| Unrecorded bank fees | 200 |
| Duplicate ledger entries | 100 |
| Missing from company records | 100 |

- Date differences were the largest category, representing 46.7% of items to review.
- The bank total was R10,331,606.77 and the ledger total was R10,409,537.60. The classified differences explained the net difference of -R77,930.83.
- The value of differences is the sum of absolute break values. It does not represent financial loss. Timing differences contribute zero to this measure.

## Recommendations

1. Investigate date differences and check whether posting delays follow a recurring pattern. Review the 94 cross-month records during period-end checks.
2. Verify unrecorded bank fees against supporting records before posting adjustments.
3. Review duplicate ledger entries and consider checks for repeated references and amounts before posting.
4. Assign missing records and amount mismatches for investigation, then rerun the reconciliation after confirmed corrections.

These recommendations are based on simulated results. The analysis identifies exceptions and does not establish their root causes.

## Follow-up questions

- Are date differences concentrated around weekends or month-end processing?
- Do missing records share a transaction type or source system?
- Did duplicate entries come from repeated imports or repeated postings?

Answering these questions would require additional source details or system logs.

## Method

1. Import the bank and ledger CSV files into SQL Server.
2. Standardize references, dates, and amounts.
3. Identify repeated ledger entries using reference and amount.
4. Join bank and ledger records by cleaned reference and compare amounts and dates.
5. Classify differences, calculate break values, and flag cross-month records.
6. Validate the signed difference between the source totals.
7. Connect Power BI to `dbo.recon_all` and build the report.

The match rate uses reconciliation rows, including separately tracked duplicates, as its denominator. A zero unexplained amount means the net difference is accounted for under the classification rules. Individual exceptions still require review.

## Repository guide

- `SQL/` contains the SQL scripts in execution order.
- `Bank_Reconciliation_Dashboard.png` is the dashboard preview.
- The Power BI report contains the interactive visuals and DAX measures.

## Running the project

Import the source CSV files as `dbo.bank_statement` and `dbo.ledger` in SQL Server. Run the scripts in `SQL/` in order in a database where the output tables do not already exist. The scripts use `SELECT INTO` to create those tables.

Connect Power BI Desktop to `dbo.recon_all` using your SQL Server and database name. If using the report file, update its data source settings to match your environment.

The source CSV files are needed to reproduce the analysis from the beginning.

