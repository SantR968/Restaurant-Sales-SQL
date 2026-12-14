import sqlite3
from pathlib import Path

ROOT = Path(__file__).resolve().parent

def read(filename):
    return (ROOT / filename).read_text(encoding="utf-8-sig")

db = sqlite3.connect(":memory:")
db.execute("PRAGMA foreign_keys=ON")
db.executescript(read("01_schema.sql"))
db.executescript(
    read("02_sample.sql").replace("START TRANSACTION;", "BEGIN;")
)

reports = [
    db.execute(query).fetchall()
    for query in read("03_reports.sql").split(";")
    if query.strip()
]

expected = [
    [
        ("2026-12-01","evening",1,14000,10000,0,4000),
        ("2026-12-01","morning",2,44000,44000,4400,0),
        ("2026-12-02","morning",1,4500,0,0,4500)
    ],
    [(103,4000),(104,4500)],
    [
        ("2026-12-01","card",36000,4400,40400),
        ("2026-12-01","cash",18000,0,18000)
    ],
    [
        ("Chilaquiles",3,36000),
        ("Soup",2,14000),
        ("Coffee",3,12500)
    ]
]

for i, (actual, target) in enumerate(zip(reports, expected), 1):
    if actual != target:
        raise AssertionError(f"Report {i} failed")
    print(f"[PASS] Report {i}")

if len(reports) != len(expected):
    raise AssertionError("Unexpected number of reports")

for values in [
    "(5,999,'cash',1,0)",
    "(5,101,'card',0,0)",
    "(5,101,'cash',1,-1)"
]:
    try:
        db.execute("INSERT INTO payments VALUES " + values)
    except sqlite3.IntegrityError:
        print("[PASS] Integrity check")
        continue
    raise AssertionError(values)

print("SUCCESS: All 7 checks passed.")
db.close()
