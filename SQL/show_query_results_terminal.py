import sqlite3
import re
from pathlib import Path

sql = Path('02_Hotel_Queries.sql').read_text(encoding='utf-8')
lines = [ln for ln in sql.splitlines() if not ln.strip().startswith('--')]
cleaned = '\n'.join(lines)
queries = [b.strip() for b in re.split(r';\s*(?:\n|$)', cleaned) if b.strip()]

conn = sqlite3.connect('hotel.db')
cur = conn.cursor()

for i, q in enumerate(queries, 1):
    cur.execute(q)
    rows = cur.fetchall()
    headers = [d[0] for d in cur.description] if cur.description else []

    print('\n' + '=' * 72)
    print(f'QUERY {i}')
    print('=' * 72)
    if headers:
        print(' | '.join(headers))
        print('-' * 72)
    for r in rows:
        print(' | '.join('' if v is None else str(v) for v in r))
    print(f'Row count: {len(rows)}')

conn.close()
