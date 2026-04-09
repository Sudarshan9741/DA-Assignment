# PlatinumRx Data Analyst Assignment

This workspace contains SQLite-ready SQL scripts, Python utilities, and spreadsheet formulas for the assignment.

## Folder Structure

- `SQL/`
  - `01_Hotel_Schema.sql`
  - `02_Hotel_Queries.sql`
  - `03_Clinic_Schema.sql`
  - `04_Clinic_Queries.sql`
- `Python/`
  - `01_Time_Converter.py`
  - `02_Remove_Duplicates.py`
- `Spreadsheets/`
  - `Ticket_Analysis.xlsx`
  - `Spreadsheet_Formulas.md`

## What’s Included

- Hotel schema + sample data + 5 query solutions
- Clinic schema + sample data + 5 query solutions
- Python scripts for both coding tasks
- Excel formulas for lookup and time-based ticket analysis

## Assumptions

- Dates are stored as ISO-formatted text so SQLite can sort and filter them reliably.
- Window functions are available in the SQLite version used in VS Code.
- The spreadsheet task is documented with formulas; the workbook can be built in Excel or Google Sheets using the provided formulas.

## Quick Checks

- Run the SQL files in order: schema first, then queries.
- Run the Python scripts directly with Python 3.
- Use the formulas in `Spreadsheets/Spreadsheet_Formulas.md` to build the workbook.
