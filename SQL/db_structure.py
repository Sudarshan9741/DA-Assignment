import sqlite3

conn = sqlite3.connect("hotel.db")
cursor = conn.cursor()

print("=" * 80)
print("DATABASE STRUCTURE AND TABLE INFORMATION")
print("=" * 80)

cursor.execute("SELECT name FROM sqlite_master WHERE type='table' ORDER BY name")
tables = cursor.fetchall()

for table_info in tables:
    table_name = table_info[0]
    print(f"\n\nTABLE: {table_name}")
    print("-" * 80)
    
    cursor.execute(f"PRAGMA table_info({table_name})")
    columns = cursor.fetchall()
    
    print("Columns:")
    for col in columns:
        col_id, col_name, col_type, notnull, default, pk = col
        pk_text = "PRIMARY KEY" if pk else ""
        print(f"  {col_name:20} {col_type:15} {pk_text}")
    
    cursor.execute(f"SELECT COUNT(*) FROM {table_name}")
    row_count = cursor.fetchone()[0]
    print(f"\nRow Count: {row_count}")

conn.close()
print("\n" + "=" * 80)
