PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS expenses;
DROP TABLE IF EXISTS clinic_sales;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS clinics;

CREATE TABLE clinics (
    cid TEXT PRIMARY KEY,
    clinic_name TEXT NOT NULL,
    city TEXT NOT NULL,
    state TEXT NOT NULL,
    country TEXT NOT NULL
);

CREATE TABLE customer (
    uid TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    mobile TEXT NOT NULL
);

CREATE TABLE clinic_sales (
    oid TEXT PRIMARY KEY,
    uid TEXT NOT NULL,
    cid TEXT NOT NULL,
    amount REAL NOT NULL,
    datetime TEXT NOT NULL,
    sales_channel TEXT NOT NULL,
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    eid TEXT PRIMARY KEY,
    cid TEXT NOT NULL,
    description TEXT NOT NULL,
    amount REAL NOT NULL,
    datetime TEXT NOT NULL,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-0100001', 'XYZ Clinic', 'Gotham', 'New York', 'USA'),
('cnc-0100002', 'City Care', 'Gotham', 'New York', 'USA'),
('cnc-0100003', 'HealWell', 'Austin', 'Texas', 'USA'),
('cnc-0100004', 'Sunrise Medical', 'Dallas', 'Texas', 'USA');

INSERT INTO customer (uid, name, mobile) VALUES
('bk-09f3e-95hj', 'Jon Doe', '97XXXXXXX0'),
('bk-09f3e-11ab2', 'Asha Verma', '98XXXXXXX1'),
('bk-09f3e-22cd3', 'Ravi Kumar', '96XXXXXXX2'),
('bk-09f3e-33ef4', 'Neha Singh', '95XXXXXXX3'),
('bk-09f3e-44gh5', 'Arjun Patel', '94XXXXXXX4');

INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999, '2021-01-10 12:03:22', 'online'),
('ord-00100-00101', 'bk-09f3e-11ab2', 'cnc-0100001', 12000, '2021-01-15 10:15:10', 'walk-in'),
('ord-00200-00200', 'bk-09f3e-22cd3', 'cnc-0100002', 18000, '2021-02-11 11:45:00', 'online'),
('ord-00200-00201', 'bk-09f3e-33ef4', 'cnc-0100002', 22000, '2021-02-20 16:20:00', 'referral'),
('ord-00200-00202', 'bk-09f3e-44gh5', 'cnc-0100003', 15000, '2021-02-18 09:30:00', 'online'),
('ord-00300-00300', 'bk-09f3e-95hj', 'cnc-0100003', 27000, '2021-03-05 13:10:00', 'walk-in'),
('ord-00300-00301', 'bk-09f3e-11ab2', 'cnc-0100003', 9000, '2021-03-16 12:50:00', 'online'),
('ord-00300-00302', 'bk-09f3e-22cd3', 'cnc-0100004', 31000, '2021-03-22 15:05:00', 'walk-in'),
('ord-00400-00400', 'bk-09f3e-33ef4', 'cnc-0100004', 14000, '2021-04-09 09:12:00', 'online'),
('ord-00400-00401', 'bk-09f3e-44gh5', 'cnc-0100001', 26000, '2021-04-19 18:40:00', 'referral'),
('ord-00400-00402', 'bk-09f3e-95hj', 'cnc-0100002', 24000, '2021-04-28 11:25:00', 'walk-in'),
('ord-00400-00403', 'bk-09f3e-11ab2', 'cnc-0100004', 10000, '2021-04-30 14:55:00', 'online');

INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('exp-0100-00100', 'cnc-0100001', 'first-aid supplies', 5000, '2021-01-31 18:00:00'),
('exp-0200-00200', 'cnc-0100002', 'consumables', 3000, '2021-02-28 17:45:00'),
('exp-0300-00300', 'cnc-0100003', 'rent', 7000, '2021-03-31 19:15:00'),
('exp-0300-00301', 'cnc-0100004', 'staff', 6000, '2021-03-20 10:10:00'),
('exp-0400-00400', 'cnc-0100001', 'marketing', 2500, '2021-04-30 20:00:00'),
('exp-0400-00401', 'cnc-0100002', 'utilities', 4000, '2021-04-30 20:10:00'),
('exp-0400-00402', 'cnc-0100003', 'rent', 6500, '2021-04-30 20:20:00'),
('exp-0400-00403', 'cnc-0100004', 'staff', 5500, '2021-04-30 20:30:00');
